From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sun, 03 Aug 2025 21:53:05 +0000
Message-ID: <421159.c3148722338@nixpkgs.nixlore.dev>
In-Reply-To: <421159@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#issuecomment-3148722338
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421159`
Commit: `d92e733bb885c9d8bee690850e9774e1e747d06a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protonmail-export

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protonmail-export

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- protonmail-export

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- protonmail-export

---

Error logs: `x86_64-darwin`

protonmail-export
<pre>[ 55%] Built target etcpp
[100%] Built target proton-mail-export-cli
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/bin/proton-mail-export.dylib
-- Installing: /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/bin/proton-mail-export-cli
-- Installing: /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/meta/Info.plist
-- Installing: /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/meta/launcher.sh
-- Installing: /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/meta/proton-mail-export-cli.sh
-- Installing: /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/meta/icon.icns
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-protonmail-export-1.0.5.drv-0/ in /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5...
patching script interpreter paths in /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5
stripping (with command strip and flags -S) in  /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/lib /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 1.0.5 in the output of the command /nix/store/hq09xpm2qgjcvvl8y4hjkm493f2i9fcd-protonmail-export-1.0.5/bin/proton-mail-export-cli --version
dyld[31736]: Library not loaded: @loader_path/proton-mail-export.dylib
  Referenced from: <79E2D416-C502-37AD-84A0-651E1E0BD8C3> {{storeDir}}/bin/proton-mail-export-cli
  Reason: tried: '{{storeDir}}/bin/proton-mail-export.dylib' (no such file), '/usr/local/lib/proton-mail-export.dylib' (no such file), '/usr/lib/proton-mail-export.dylib' (no such file, not in dyld cache)</pre>

---

Error logs: `aarch64-darwin`

protonmail-export
<pre>[ 55%] Built target etcpp
[100%] Built target proton-mail-export-cli
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/bin/proton-mail-export.dylib
-- Installing: /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/bin/proton-mail-export-cli
-- Installing: /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/meta/Info.plist
-- Installing: /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/meta/launcher.sh
-- Installing: /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/meta/proton-mail-export-cli.sh
-- Installing: /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/meta/icon.icns
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-protonmail-export-1.0.5.drv-0/ in /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5...
patching script interpreter paths in /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5
stripping (with command strip and flags -S) in  /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/lib /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 1.0.5 in the output of the command /nix/store/0mjvag4v6cix9n42z0q30wndy4jp5l26-protonmail-export-1.0.5/bin/proton-mail-export-cli --version
dyld[40415]: Library not loaded: @loader_path/proton-mail-export.dylib
  Referenced from: <EEF5C97F-6E6F-3211-9E73-A7717059BABD> {{storeDir}}/bin/proton-mail-export-cli
  Reason: tried: '{{storeDir}}/bin/proton-mail-export.dylib' (no such file), '/usr/local/lib/proton-mail-export.dylib' (no such file), '/usr/lib/proton-mail-export.dylib' (no such file, not in dyld cache)</pre>
