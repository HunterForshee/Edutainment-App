//
//  ContentView.swift
//  Edutainment App
//
//  Created by Student on 11/18/25.
//

import SwiftUI

struct ContentView: View {
    @State private var score = 0
    @State private var chosenMultiple = 2
    @State private var multibles = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
    @State private var numbs = Int.random(in: 2..<13)
    @State private var showOtherScreen = false
    @State private var numberOfQuestions = 5
    @State private var rounds = 1
    @State private var answer = ""
    @State private var showingAlert = false
    @State private var showBadAlert = false
    @State private var endGameAlert = false
    @State private var startGameButton = false
    @State private var showGameButton = true
    
    let questionOptions = [5, 10, 20]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Which multiple do you want to learn") {
                    Stepper ("Multiple: \(chosenMultiple)", value: $chosenMultiple, in: 2...12, step: 1)
                }
                Section("How many questions do you want") {
                    Picker("Number of Questions", selection: $numberOfQuestions) {
                        ForEach(questionOptions, id: \.self) {
                            Text("\($0)")
                        }
                    }
                    .pickerStyle(.segmented)
                }
                Section {
                    if showGameButton == true {
                        Button("Start game") {
                            
                            startGameFunc()
                        }
                        
                        if startGameButton && rounds <= numberOfQuestions {
                            Text("Question \(rounds)")
                                .padding()
                            Text("What is \(chosenMultiple) x \(numbs)?")
                                .padding()
                            TextField("Answer", text: $answer)
                                .keyboardType(.numberPad)
                                .padding()
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                            Button("turn in") {
                                checkAnswer()
                            }
                        }
                    }
                }
                .navigationTitle("Edutainment")
                .navigationBarTitleDisplayMode(.inline)
            }
            .alert("Correct Answer", isPresented: $showingAlert) {
                Button("OK") {
                }
            } message: {
                Text("You got that right!")
            }
            .alert("Wrong Answer", isPresented: $showBadAlert) {
                Button("OK") {
                }
            } message: {
                Text("You got that wrong, better luck next time.")
            }
            .alert("Game End", isPresented: $endGameAlert) {
                Button("OK") {
                }
            } message: {
                Text("Game Over! You got \(score) right!")
            }
        }
    }
    func checkAnswer() {
        if Int(answer) == chosenMultiple * numbs {
            score += 1
            showingAlert = true
        } else {
            showBadAlert = true
        }
        
        rounds += 1
        
        if rounds > numberOfQuestions {
            endGameAlert = true
            showGameButton = true
            startGameButton = false
        } else {
            numbs = Int.random(in: 2..<13)
            answer = ""
        }
    }
//    func runGame() {
//        if startGameButton == true {
//            if rounds == numberOfQuestions + 1 {
//                endGameAlert = true
//            }
//        }
//    }
    func startGameFunc() {
        score = 0
        rounds = 1
        answer = ""
        showGameButton = true
        startGameButton = true
        numbs = Int.random(in: 2..<13)
    }
    
}

#Preview {
    ContentView()
}
