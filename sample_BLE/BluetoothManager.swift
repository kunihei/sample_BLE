//
//  BluetoothManager.swift
//  sample_BLE
//
//  Created by 祥平 on 2026/12/07.
//

import CoreBluetooth
import Combine

class BluetoothManager: NSObject, ObservableObject, CBCentralManagerDelegate {
    var centralManager: CBCentralManager!
    @Published private(set) var isBluetoothAvailable = false
    
    // ① CBCentralManagerの初期化
    override init() {
        super.init()
        self.centralManager = CBCentralManager(delegate: self, queue: nil)
    }
    
    // ② Bluetoothの状態変化を取得
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        print("state: \(central.state)")
        self.isBluetoothAvailable = central.state == .poweredOn
        switch central.state {
        case .unknown:
            print("Bluetoothの状態が不明")
            
        case .resetting:
            print("Bluetoothのリセット中")
            
        case .unsupported:
            print("Bluetoothに対応していない")
            
        case .unauthorized:
            print("Bluetoothの利用権限がない")
            
        case .poweredOff:
            print("BluetoothがOFF")
        case .poweredOn:
            print("BluetoothがON")
        @unknown default:
            print("予期せぬ状態")
        }
    }
    
    // ③ BLE機器の発見
    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String : Any], rssi RSSI: NSNumber) {
        print("発見したデバイス: \(peripheral)")
        print("RSSI: \(RSSI) dBm")
    }
    
    func startScan() {
        self.centralManager.scanForPeripherals(withServices: nil)
        print("スキャン開始")
    }
    
    func stopScan() {
        self.centralManager.stopScan()
        print("停止処理を行いました")
    }
    
}

