import SwiftUI

struct EmojiItem: Identifiable {
    let id = UUID()
    let emoji: String
    var count: Int
}

struct ContentView: View {
    
    @State private var emojis: [EmojiItem] = [
        EmojiItem(emoji: "🤣", count: 3),
        EmojiItem(emoji: "😜", count: -2),
        EmojiItem(emoji: "😀", count: 2),
        EmojiItem(emoji: "🤩", count: 1),
        EmojiItem(emoji: "😂", count: -1)
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(emojis.indices, id: \.self) { index in
                    HStack {
                        Text(emojis[index].emoji)
                            .font(.largeTitle)
                        
                        Text("Counter: \(emojis[index].count)")
                            .foregroundColor(.red)
                            .font(.headline)
                        
                        Spacer()
                        
                        Button {
                            emojis[index].count += 1
                        } label: {
                            Text("+")
                                .frame(width: 35, height: 35)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.red)
                                )
                        }
                        .buttonStyle(.borderless)
                        
                        Button {
                            emojis[index].count -= 1
                        } label: {
                            Text("-")
                                .frame(width: 35, height: 35)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.red)
                                )
                        }
                        .buttonStyle(.borderless)
                    }
                    .padding(.vertical, 5)
                }
            }
            .navigationTitle("Emoji Counter")
        }
    }
}

#Preview {
    ContentView()
}
