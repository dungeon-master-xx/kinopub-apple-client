//
//  Color+Extension.swift
//
//
//  Created by Kirill Kunst on 22.07.2023.
//

import Foundation
import SwiftUI
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

// Local patch: Xcode 27.2 builds this package's asset catalog so that Color(_:bundle: .module)
// resolves to nothing at runtime ("No color named ... found"), making text invisible. Values are
// copied from Media.xcassets/Colors; keep them in sync if the catalog changes.
extension Color {
  public struct KinoPub {
    public static let accent = rgb(0x6BC788)
    public static let accentRed = rgb(0xD9534F)
    public static let accentBlue = rgb(0x0473D8)
    public static let background = rgb(light: 0xFFFFFF, dark: 0x1C202B)
    public static let text = rgb(light: 0x000000, dark: 0xB0B1B5)
    public static let subtitle = rgb(0x75777E)
    public static let selectionBackground = rgb(0x393939)
    public static let skeleton = rgb(light: 0xE2E3E6, dark: 0x2E333F)

    private static func rgb(_ hex: UInt32) -> Color {
      Color(.sRGB, red: channel(hex, 16), green: channel(hex, 8), blue: channel(hex, 0))
    }

    private static func channel(_ hex: UInt32, _ shift: UInt32) -> Double {
      Double((hex >> shift) & 0xFF) / 255
    }

    private static func rgb(light: UInt32, dark: UInt32) -> Color {
      #if canImport(UIKit)
      return Color(UIColor { $0.userInterfaceStyle == .dark ? platformColor(dark) : platformColor(light) })
      #elseif canImport(AppKit)
      return Color(NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua ? platformColor(dark) : platformColor(light)
      })
      #endif
    }

    #if canImport(UIKit)
    private static func platformColor(_ hex: UInt32) -> UIColor {
      UIColor(red: channel(hex, 16), green: channel(hex, 8), blue: channel(hex, 0), alpha: 1)
    }
    #elseif canImport(AppKit)
    private static func platformColor(_ hex: UInt32) -> NSColor {
      NSColor(srgbRed: channel(hex, 16), green: channel(hex, 8), blue: channel(hex, 0), alpha: 1)
    }
    #endif
  }
}
