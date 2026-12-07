//
//  ContentView.swift
//  sample_BLE
//
//  Created by 祥平 on 2026/12/07.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var bluetoothManager = BluetoothManager()
    var body: some View {
        VStack(spacing: 20) {
            Text("BLE Scanner")
            
            Button("START SCAN") {
                bluetoothManager.startScan()
            }.disabled(!bluetoothManager.isBluetoothAvailable)
            Button("スキャン停止"){
                bluetoothManager.stopScan()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
