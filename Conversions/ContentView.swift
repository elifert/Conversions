//
//  ContentView.swift
//  Conversions
//
//  Created by Elif Ertuğrul on 14.08.2025.
//

import SwiftUI

struct ContentView: View {
    let units = ["milliliters", "liters", "cups", "pints", "gallons"]
    @FocusState var isFocused: Bool
    @State private var inputUnit = "milliliters"
    @State private var outputUnit = "milliliters"
    @State private var inputNumber: Double = 0.0
    var inputToML: Double {
        switch inputUnit {
        case "milliliters":
            return 1
        case "liters":
            return 1000
        case "cups":
            return 236.5
        case "pints":
            return 473.1
        case "gallons":
            return 3785
        default:
            return 0
        }
    }
    
    var OutputToML: Double {
        switch outputUnit {
        case "milliliters":
            return 1
        case "liters":
            return 1000
        case "cups":
            return 236.5
        case "pints":
            return 473.1
        case "gallons":
            return 3785
        default:
            return 0
        }
    }
    
    var result: Double {
        let result = inputToML * inputNumber / OutputToML
        return result
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Enter number to convert") {
                    TextField("Enter number to convert", value: $inputNumber, format: .number)
                        .focused($isFocused)
                        .keyboardType(.decimalPad)
                }
                Section("Select input unit") {
                    Picker("Units", selection: $inputUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.automatic)
                }
                Section("Select output unit") {
                    Picker("Units", selection: $outputUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.automatic)
                }
                Section("Result") {
                    Text(result, format: .number)
                }
            }
            .navigationTitle("Convert Volumes")
            .toolbar {
                if isFocused {
                    Button("Done") {
                        isFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
