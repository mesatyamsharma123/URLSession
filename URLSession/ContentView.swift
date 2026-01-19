//
//  ContentView.swift
//  URLSession
//
//  Created by Satyam Sharma Chingari on 16/01/26.
//

import SwiftUI

struct Responses : Codable {
    var results: [Results]
}

struct Results : Codable {
    var trackId : Int
    var trackName : String
    var collectionName : String
}


struct ContentView: View {
    @State private var results = [Results]()
    var body: some View {
        List(results,id: \.trackId){ item in
            VStack{
                Text("\(item.trackName) ")
                    .font(.largeTitle)
                
            }
            
        }
        .task {
            await loadData()
            
        }
    }
    
    func loadData() async {
        
        guard let url = URL(string: "https://itunes.apple.com/search?term=taylor+swift&entity=song") else {
            return
        }
        
        
        
    }
}

#Preview {
    ContentView()
}
