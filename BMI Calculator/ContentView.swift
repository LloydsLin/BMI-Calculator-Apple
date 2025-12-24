import SwiftUI
import UIKit


enum BMIStatus {
    case underweight
    case normal
    case overweight
}

class BMICalculator {
    var weight: Double // in Kilograms
    var height: Double // in Meters
    
    init(weight: Double, height: Double) {
        self.weight = weight
        self.height = height
    }
    
    func calculateScore() -> Double {
        return weight / (height * height)
    }
    
    func determineStatus(score: Double) -> BMIStatus {
        if score < 18.5 {
            return .underweight
        } else if score < 24.9 {
            return .normal
        } else {
            return .overweight
        }
    }
}

//UI

struct ContentView: View {
    // State variables
    @State private var weightInput: String = ""
    @State private var heightInput: String = ""
    @State private var selectedGender = "Male"
    @State private var ageInput: String = ""
    
    // Result variables
    @State private var bmiResult: String = ""
    @State private var resultMessage: String = ""
    @State private var messageColor: Color = .black
    @State private var showResults: Bool = false
    
    let genderOptions = ["Male", "Female"]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 25) {
                
                Text("Health Checker")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.bottom, 20)
                
                //Inputs
                VStack(alignment: .leading, spacing: 15) {
                    
                    
                    HStack {
                        TextField("Age", text: $ageInput)
                            .keyboardType(.numberPad)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        
                        Picker("Gender", selection: $selectedGender) {
                            ForEach(genderOptions, id: \.self) { gender in
                                Text(gender)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                    
                   
                    Text("Weight (kg)")
                        .font(.caption)
                        .foregroundColor(.gray)
                    TextField("Enter weight in kg", text: $weightInput)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    
                    Text("Height (cm)")
                        .font(.caption)
                        .foregroundColor(.gray)
                    TextField("Enter height in cm", text: $heightInput)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding()
                // FIX 1: Added "uiColor:" label here
                .background(Color(uiColor: .secondarySystemBackground))
                .cornerRadius(12)
                
             
                Button(action: calculateBMI) {
                    Text("Calculate BMI")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
             
                if showResults {
                    VStack(spacing: 10) {
                        Text("Your BMI: \(bmiResult)")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text(resultMessage)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(messageColor)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(messageColor, lineWidth: 2)
                            )
                    }
                    .padding(.top, 20)
                    .transition(.scale)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("BMI Calculator")
            .navigationBarHidden(true)
        }
    }
    
   
    func calculateBMI() {
        guard let weight = Double(weightInput),
              let heightCm = Double(heightInput) else {
            return
        }
        
        let heightMeters = heightCm / 100
        let person = BMICalculator(weight: weight, height: heightMeters)
        
        let score = person.calculateScore()
        let status = person.determineStatus(score: score)
        
        bmiResult = String(format: "%.2f", score)
        
        switch status {
        case .normal:
            resultMessage = "You have a Normal Weight"
            messageColor = .green
        case .underweight:
            resultMessage = "You are Underweight"
            messageColor = .red
        case .overweight:
            resultMessage = "You are Overweight"
            messageColor = .red
        }
        
        withAnimation {
            showResults = true
        }
        
        
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
