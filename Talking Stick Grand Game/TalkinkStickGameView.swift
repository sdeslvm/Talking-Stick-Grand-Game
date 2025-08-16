import Foundation
import SwiftUI

struct TalkingStickEntryScreen: View {
    @StateObject private var loader: TalkingStickWebLoader

    init(loader: TalkingStickWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            TalkingStickWebViewBox(loader: loader)
                .opacity(loader.state == TalkingStickWebStatus.finished ? 1 : 0.5)
            switch loader.state {
            case TalkingStickWebStatus.progressing(let percent):
                TalkingStickProgressIndicator(value: percent)
            case TalkingStickWebStatus.failure(let err):
                TalkingStickErrorIndicator(err: err)  // err теперь String
            case TalkingStickWebStatus.noConnection:
                TalkingStickOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct TalkingStickProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            TalkingStickLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct TalkingStickErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct TalkingStickOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
