//
//  ContentView.swift
//  Learning Journy
//
//  Created by Norah Khalid on 16/10/2025.
//

import SwiftUI

struct ContentView: View {
    @State var SelectedTimeFrame: TimeFrame = .week
    @State var learn: String = ""
    
    enum TimeFrame: String, CaseIterable {
        case week = "Week"
        case month = "Month"
        case year = "Year"
        
        
        var id: String { self.rawValue }
    }
    
    var body: some View {
        NavigationStack{
            VStack {
                
                ZStack{
                    Circle()
                    
                        .frame(width: 109, height: 109)
                        .glassEffect(.clear.tint(.bro.opacity(0.4)))
                    Image(systemName: "flame.fill")
                        .font(.system(size: 36, weight:.bold))
                        .foregroundColor(Color.orn)
                }
                .padding(.bottom,60)
                VStack(alignment: .leading)
                {
                    Text("Hello Learner")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.bottom ,0.5)
                    
                    
                    Text("This app will help you learn everyday!")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.gray)
                        .padding(.bottom, 30)
                    Text("I want to learn it in a")
                        .font(.system(size: 22, weight: .regular))
                        .foregroundColor(.white)
                    
                    
                    ZStack(alignment: .leading) {
                        
                        if learn.isEmpty {
                            Text("Swift")
                                .font(.system(size: 20, weight: .regular))
                                .foregroundColor(.gray.opacity(0.5))
                        }
                        TextField("", text: $learn)
                            .font(.system(size: 20, weight: .regular))
                            .foregroundColor(.white)
                    }
                    
                    Divider()
                        .frame(height: 1)
                        .background(Color.gray.opacity(0.3))
                        .padding(.trailing,10)
                        .padding(.bottom,20)
                    
                    
                    Text("I want to learn it in a")
                        .font(.system(size: 22, weight: .regular))
                        .foregroundColor(.white)
                    
                    HStack{
                        ForEach( TimeFrame.allCases, id: \.self)
                        { TimeFrame in
                            Button ( action: {
                                SelectedTimeFrame = TimeFrame
                                
                            },
                                     label: {
                                Text(TimeFrame.rawValue)
                                    .font(Font.system(size: 17, weight: .semibold))
                                    .foregroundColor(.white)
                                    .frame(width: 97, height: 48)
                                    .glassEffect(.clear .tint ( SelectedTimeFrame == TimeFrame ? Color.orn : Color.gray.opacity(0.3)))
                            }
                            )
                        }
                        
                    }
                    Spacer()
                    
                    NavigationLink(destination: LogDayView()){
                        
                        Text ("Start Learning")
                            .font(Font.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 182, height: 48)
                            .glassEffect(.clear .tint(.orn))
                    }
                    .padding(.leading,68)
                    .padding(.horizontal, 30)
                    .padding(.bottom, 20)
                }
                .padding(.leading, 10)
                .ignoresSafeArea()
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}

