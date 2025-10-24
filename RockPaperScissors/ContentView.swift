//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Student on 10/22/25.
//

import SwiftUI

enum Choices: String, CaseIterable {
    case Scissors = "✂️", Paper = "📄", Rock = "🪨"
}

struct ContentView: View {
    
    @State private var computerChoice = Choices.allCases.first!
    @State private var gameOutcome = ""
    
    @State private var wins = 0
    @State private var round = 0
    
    @State private var showAlert = false
    @State private var showComputerChoice = false
    
    var body: some View {
        GeometryReader { geo in
            VStack {
                // Computer section
                VStack {
                    if !showComputerChoice {
                        Text("🤖 Opponent 🤖")
                            .font(.system(size: 50))
                    } else {
                        Text(computerChoice.rawValue)
                            .font(.system(size: 100))
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height / 2)
                
                // Player section
                VStack {
                    Text("Make Your Choice:")
                        .padding()
                    
                    HStack {
                        Spacer()
                        Text("Wins: \(wins)")
                        Spacer()
                        Text("Round: \(round)")
                        Spacer()
                    }
                    .padding(.bottom)
                    
                    HStack(spacing: 20) {
                        ForEach(Choices.allCases, id: \.self) { option in
                            Button(action: {
                                // Start the round
                                round += 1
                                
                                // Generate computer choice
                                let index = Int.random(in: 0 ..< Choices.allCases.count)
                                computerChoice = Choices.allCases[index]
                                showComputerChoice = true
                                
                                // Check if win
                                checkWin(playerChoice: option)
                            }) {
                                Text(option.rawValue)
                                    .font(.system(size: geo.size.width / CGFloat(Choices.allCases.count) / 2))
                                    .frame(width: 80, height: 80)
                                    .background(Color.blue.opacity(0.2))
                                    .clipShape(Circle())
                            }
                        }
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height / 2)
            }
            .alert("You \(gameOutcome)!", isPresented: $showAlert) {
                Button("Play again!", role: .cancel) {
                    showComputerChoice = false
                }
            }
        }
    }
    
    // MARK: - Game Logic
    func checkWin(playerChoice: Choices) {
        switch playerChoice {
        case .Scissors:
            if computerChoice == .Scissors {
                gameOutcome = "Draw"
            } else if computerChoice == .Paper {
                gameOutcome = "Win"
                wins += 1
            } else {
                gameOutcome = "Lose"
            }
        case .Paper:
            if computerChoice == .Scissors {
                gameOutcome = "Lose"
            } else if computerChoice == .Paper {
                gameOutcome = "Draw"
            } else {
                gameOutcome = "Win"
                wins += 1
            }
        case .Rock:
            if computerChoice == .Scissors {
                gameOutcome = "Win"
                wins += 1
            } else if computerChoice == .Paper {
                gameOutcome = "Lose"
            } else {
                gameOutcome = "Draw"
            }
        }
        showAlert = true
    }
}

#Preview {
    ContentView()
}

