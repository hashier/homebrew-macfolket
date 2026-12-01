cask "macfolket" do
  version "2026.2"
  sha256 "0862ffda540eb71132416369eec84f7581b0d654aa6e88e29e14bbdb4176f6c9"

  url "https://github.com/hashier/MacFolket/releases/download/v#{version}/MacFolket-#{version}.zip"
  name "MacFolket"
  desc "Swedish-English dictionary for macOS Dictionary.app"
  homepage "https://github.com/hashier/MacFolket"

  # The pkg installer puts the dictionary in /Library/Dictionaries. With that copy and
  # this one registered, Dictionary.app shows duplicates, so abort the install.
  #
  # There is no check for ~/Library/Dictionaries on purpose: that is the artifact target
  # below, so Homebrew itself refuses to replace a copy it did not install. A check here
  # would never fire either, because if_path_exists does not expand "~".
  preflight_steps do
    if_path_exists "/Library/Dictionaries/Svensk-English.dictionary/Contents/Info.plist" do
      run "/bin/sh",
          args:         ["-c", "echo 'Older MacFolket found, remove it and retry: " \
                               "sudo rm -rf /Library/Dictionaries/Svensk-English.dictionary' >&2; exit 1"],
          print_stderr: false
    end
  end

  artifact "Svensk-English.dictionary", target: "~/Library/Dictionaries/Svensk-English.dictionary"
end
