From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 11 Apr 2024 06:06:08 +0000
Message-ID: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are [Weijia Wang](https://github.com/wegank) & [Jörg Thalheim](https://github.com/Mic92), the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 24.05 ("_Uakari_").

As we approach the next release of NixOS, it's time to discuss the upcoming feature freeze period. We want to ensure that this release is as stable and reliable as possible, and your contributions are crucial to achieving that goal, here are the two upcoming dates in that context:

- **2024-04-17**: Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
- **2024-05-01**: Restrict all breaking changes except for desktop environments.

The complete timeline is available here:

- https://github.com/NixOS/nixpkgs/issues/303285

The first restriction will be in place very soon, therefore, we encourage all teams to check in now and mention possible roadblocks, so we get a good overview of what's ahead.

# Blockers

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [24.05 Blockers project](https://github.com/orgs/NixOS/projects/59).

# Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

# Desktop environments

- [x] Cinnamon: @bobby285271 @mkg20001
- [x] DDE: @wineee
- [x] Enlightenment: @NixOS/enlightenment
- [x] GNOME: @NixOS/gnome @bobby285271 @dasj19 @amaxine
- [x] Lomiri: @OPNA2608
- [x] Lumina: @NixOS/lumina
- [x] LXQt: @NixOS/lxqt
- [x] MATE: @bobby285271 @johannesloetzsch @romildo
- [x] Pantheon: @NixOS/pantheon
- [x] Qt / KDE: @NixOS/qt-kde @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000
- [x] Xfce: @bobby285271 @romildo @muscaln

# Platforms

- [x] Darwin: @NixOS/darwin-maintainers

# Languages ecosystem

- [x] BEAM: @NixOS/beam @minijackson
- [x] C: @matthewbauer @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter
- [x] Dhall: @Gabriella439 @ehmry
- [x] Go: @NixOS/golang
- [x] Haskell: @NixOS/haskell
- [x] Lisp: @NixOS/lisp @hraban
- [x] Lua: @NixOS/lua
- [x] Node.js: @lilyinstarlight @marsam @winterqt
- [x] OCaml: @NixOS/ocaml @Alizter @vbgl
- [x] Perl: @stigtsp
- [x] PHP: @NixOS/php
- [x] Python: @FRidh @mweinelt @jonringer @tjni
- [x] R: @bcdarwin @jbedo
- [x] Ruby: @marsam
- [x] Rust: @NixOS/rust
- [x] Zig: @AndersonTorres @figsoda

# Compilers, build systems

- [x] Bazel: @mboes @marsam @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec
- [x] LLVM: @dtzWill @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann

# Programs

- [x] Geospatial: @NixOS/geospatial @l0b0

# Modules

- [x] ACME: @aanderse @andrew-d @arianvp @emilazy @flokli @m1cr0man
- [x] systemd: @NixOS/systemd

# Core

- [x] Docs:
- [x] Marketing: @garbas @tomberek
- [x] Module system: @infinisil @roberth
- [x] Nix/nix-cli ecosystem: @NixOS/nix-team 
- [x] NixOS tests: @tfc

# Everyone Else

@NixOS/nixpkgs-committers @NixOS/release-engineers

# Finally

No issue is too big or too small, but let's remember that we are all working on the project voluntarily in our free time here, so let's focus on issues that can be realistically addressed in the remaining time before the release.

We thank everyone for their contribution!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303286
