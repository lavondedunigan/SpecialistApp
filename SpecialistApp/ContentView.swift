//
//  ContentView.swift
//  SpecialistApp
//
//  Created by Lavonde Dunigan on 9/9/25.
//

import SwiftUI

struct specialist: Identifiable {
    let id = UUID ()
    let name: String           // LaVonde
    let specailty: String      // Lashes
    let salaryRange: String    // $50.00 - $150.00
    let rating: Double         // 4.8
    let imageName: String
}

struct ContentView: View {
    let specialists: [Specialist] = [
        Specialist(name: "LaVonde Dunigan", specialty: "Eyebrows", salaryRange: "$500 - $800", rating: 11.99, image: "person"),
        Specialist(name: "Sommers Smith", specialty: "Eyebrows", salaryRange: "$500 - $800", rating: 11.99, image: "person"),
        Specialist(name: "Johnnie Bradley", specialty: "Eyebrows",  salaryRange: "$500 - $800", rating: 11.99, image: "person"),
        Specialist(name: "Alexis Parker", specialty:  "Eyebrows", salaryRange: "$500 - $800", rating: 11.99, image: "person"),
        Specialist(name: "Bridget Luguci", specialty: "Eyebrows",  salaryRange: "$500 - $800", rating: 11.99, image: "person"),
        Specialist(name: "Taylor Tate", specialty: "Eyebrows",  salaryRange: "$500 - $800", rating: 11.99, image: "person")
]
    var body: some View {
        
        VStack (alignment: .leading, spacing: 30){
        
                // MARK: - Header -> Title and Search Box
                VStack {
                    Text("Find Your  \n Beauty Specialist!")
                        .font(.title)
                        .bold()
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.white)
                    
                    TextField("Search for beauty specialist....", text:
                        .constant(""))
                        .padding()
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    
                } // END - Title and Seacrch Box
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.indigo)
                    
                    // MARK: - Categories
                    VStack {
                        HStack {
                            Text("Categories")
                                .font(.headline)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            
                            NavigationLink(destination: EmptyView()) {
                                Text("See all")
                                    .foregroundStyle(Color.background)
                                    .font(.headline)
                            }
                            .padding(.horizontal, 20)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                
                                HStack (spacing: 20) {
                                    Circle()
                                        .fill(Color.indigo)
                                        .frame(width: 30, height: 30)
                                        .shadow(radius: 5)
                                        .navigationTitle(Text("Nail Art"))
                                    Circle()
                                        .fill(Color.indigo)
                                        .frame(width: 30, height: 30)
                                        .shadow(radius: 5)
                                        .navigationTitle(Text("Makeup"))
                                    Circle()
                                        .fill(Color.indigo)
                                        .frame(width: 30, height: 30)
                                        .shadow(radius: 5)
                                        .navigationTitle(Text("Hair Care"))
                                    Circle()
                                        .fill(Color.indigo)
                                        .frame(width: 30, height: 30)
                                        .shadow(radius: 5)
                                        .navigationTitle(Text("Massage"))
                                    Circle()
                                        .fill(Color.indigo)
                                        .frame(width: 30, height: 30)
                                        .shadow(radius: 5)
                                        .navigationTitle(Text("Spa"))
                                }
                                .padding()
                            }
                            
                        } // END - Categories
                        .padding(.horizontal, 20)
                        
                    }// MARK: - Top Specialist
                    VStack (alignment: .leading, spacing: 20){
                        
                        Text("Top Specialists")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        ScrollView {
                            
                            VStack (spacing: 30){
                                ForEach(specialists) { specialist in
                                    CategoryView(specialist: specialist)
                                }
                        
                    }
                }
                
                
            }// END - Top Specialist
                .padding(.horizontal, 20)
            
        } // END - Categories and Specialist
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    
            
        } //END - ZStack -Background Color
 } // END - body
 // END - Contentview

#Preview {
    
ContentView()
   // END -  CategoryView()
}
