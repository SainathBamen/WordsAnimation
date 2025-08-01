//
//  ContentView.swift
//  WordsAnimation View
//
//  Created by Sainath bamen on 01/08/25.
//

import SwiftUI

struct ContentView: View {
    let words = ["SwiftUI", "makes", "animations", "easy"]
    @State private var visibleWordCount = 0

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea() //For making background black.
            HStack(spacing: 12) {
                ForEach(0..<words.count, id: \.self) { index in
                    Text(words[index])
                        .padding(.vertical, 8)
                        .padding(.horizontal, 12)
                        .background(
                            LinearGradient(colors: [Color.purple, Color.blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                        )
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.4), radius: 4, x: 2, y: 2)
                        .opacity(index < visibleWordCount ? 1 : 0)
                        .scaleEffect(index < visibleWordCount ? 1 : 0.5)
                }
            }
            .padding()
        }
        .onAppear {
            for index in 0..<words.count {
                DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.3) {
                    withAnimation(.spring(response: 0.9, dampingFraction: 0.3)) {
                        visibleWordCount += 1
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
