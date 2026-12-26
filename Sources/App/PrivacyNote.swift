import SwiftUI

struct PrivacyNote: View {
    static let seenKey = "privacy.noteSeen"
    static let sourceURL = URL(string: "https://github.com/solomonxie/ear-to-listen-podcasts")!

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 0) {
                    Image(systemName: "lock.fill")
                        .font(.title)
                        .foregroundStyle(.green)
                        .frame(width: 60, height: 60)
                        .background(Color.green.opacity(0.15), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .padding(.bottom, 14)
                        .accessibilityHidden(true)
                    Text("Your library\nstays yours")
                        .font(.title2.weight(.heavy))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 6)
                    Text("No account, no ads, no tracking.")
                        .font(.subheadline).foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 24)
                    VStack(alignment: .leading, spacing: 18) {
                        item("iphone", .blue, "Kept on your device",
                             "Your library, playlists and transcripts are stored here. Keys stay in the Keychain. There are no Ear to Listen servers.")
                        item("icloud.fill", .indigo, "Your own storage",
                             "iCloud Drive backup starts off. Restoring from it after a reinstall turns it on, and Remove All App Data saves a last copy there either way. A bucket you connect also gets backups, artwork you pick and a list of your YouTube videos.")
                        item("globe", .orange, "Online only for what you use",
                             "Audio streams from your storage. YouTube videos come from YouTube, whose player may show ads and track you. With your AI key, audio or text goes to that provider, including file names and tags during sync. Image search sends names to Google in your browser.")
                        item("chevron.left.forwardslash.chevron.right", .green, "Open source",
                             "Anyone can read the code and check these promises.", link: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 24).padding(.top, 36).padding(.bottom, 8)
            }
            Button { dismiss() } label: {
                Text("Got it").font(.headline).frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal, 24).padding(.vertical, 16)
        }
        .presentationDragIndicator(.visible)
    }

    private func item(
        _ symbol: String, _ tint: Color, _ title: LocalizedStringKey, _ detail: LocalizedStringKey, link: Bool = false
    ) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol)
                .font(.body.weight(.semibold))
                .foregroundStyle(tint)
                .frame(width: 34, height: 34)
                .background(tint.opacity(0.15), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.weight(.semibold))
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
                if link {
                    Link(destination: Self.sourceURL) {
                        Text(verbatim: "github.com/solomonxie/ear-to-listen-podcasts")
                            .font(.subheadline)
                            .multilineTextAlignment(.leading)
                    }
                    .padding(.top, 2)
                }
            }
            .fixedSize(horizontal: false, vertical: true)
        }
    }
}

extension View {
    func privacyNoteOnFirstLaunch() -> some View { modifier(PrivacyNoteOnFirstLaunch()) }
}

private struct PrivacyNoteOnFirstLaunch: ViewModifier {
    @AppStorage(PrivacyNote.seenKey) private var seen = false
    @State private var showing = false

    func body(content: Content) -> some View {
        content
            .onAppear {
                #if !SCREENSHOTS
                if !seen && !AppMode.isDemo { showing = true }
                #endif
            }
            .sheet(isPresented: $showing, onDismiss: { seen = true }) { PrivacyNote() }
    }
}
