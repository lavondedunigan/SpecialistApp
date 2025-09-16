//
//  CategoryView.swift
//  SpecialistApp
//
//  Created by Lavonde Dunigan on 9/9/25.
//

import SwiftUI

struct Specialist: Identifiable {
    var id: UUID = UUID()
    var name: String
    let specialty: String
    let salaryRange: String
    let rating: Double
    let image: String
}
    
struct CategoryView: View {
    
    let specialist: Specialist
    
        var body: some View {
            
            HStack {
                Image(systemName: specialist.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40)
                    .clipShape(.circle)
                    .foregroundStyle(Color.background)
                
                VStack (alignment: .leading){
                    Text(specialist.name)
                        .font(.headline)
                        .foregroundColor(Color.background)
                    
                    Text(specialist.specialty)
                        .font(.caption)
                    
                    Text(specialist.salaryRange)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                VStack {
                    
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                            .font(.caption)
                        
                        Text(String(specialist.rating))
                            .font(.caption)
                            .fontWeight(.bold)
                    }
                    
                    Button(action: {}) {
                        Text("Book")
                            .foregroundStyle(.white)
                            .fontWeight(.bold)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 2)
                            .background(Color.background)
                            .cornerRadius(10)
                    }
                    
                }
            }
        .frame(width: .infinity, height: 100)
        .padding(.horizontal, 20)
        .background(Color.white.opacity(0.8))
    }
}
#Preview {
    

// END-CategoryView(specialist: specialists(0))
}
