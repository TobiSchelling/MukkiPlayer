//
//  TileGridView.swift
//  MukkiPlayer
//
//  Created by Tobias Schelling on 02.01.26.
//

import SwiftUI
import Observation

@MainActor
@Observable
class TileGridModel {
    var tiles: [TileModel]

    init() {
        tiles = (0..<9).map { TileModel(position: $0) }
    }
}

struct TileGridView: View {
    @State private var gridModel = TileGridModel()

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(gridModel.tiles, id: \.position) { tileModel in
                TileView(tileModel: tileModel)
                    .aspectRatio(1.0, contentMode: .fit)
            }
        }
        .padding(16)
    }
}

#Preview {
    TileGridView()
}
