//
//  ContentView.swift
//  vibe-0917-hello-world
//
//  Created by Junsang Dong on 9/17/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 24) {
            // Welcome icon with SF Symbol
            Image(systemName: "hand.wave.fill")
                .font(.system(size: 60))
                .foregroundStyle(.blue)
                .symbolEffect(.bounce, value: isAnimating)
                .accessibilityLabel("Welcome wave")
            
            // Main greeting text
            Text("Hello Vibe")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
                .accessibilityAddTraits(.isHeader)
            
            // Subtitle with secondary text style
            Text("Welcome to your iOS app")
                .font(.title3)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .accessibilityLabel("Welcome message")
        }
        .padding(.horizontal, 32)
        .padding(.vertical, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
        .onAppear {
            // Trigger animation when view appears
            withAnimation(.easeInOut(duration: 1.0)) {
                isAnimating = true
            }
        }
    }
}

#Preview {
    ContentView()
}
