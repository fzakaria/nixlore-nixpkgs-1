From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Fri, 27 Sep 2024 17:15:36 +0000
Message-ID: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this is your NixOS 24.11 ("*Vicuna*") release managers, [Tristan Ross](https://github.com/RossComputerGuy) & [Weijia Wang](https://github.com/wegank).

Today we're glad to announce the kickoff of the release schedule. Because of that, it's time to discuss the feature freeze. NixOS releases have had a history of being stable and reliable and we would like to continue that. I would like to also point out that if there's any issues with the aarch64 platforms, that we could get those fixed or any other improvements done.

Some important dates of concern:
- **2024-10-11**: Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
- **2024-10-25**: Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes

Our full 24.11 release schedule is available here
- https://github.com/NixOS/nixpkgs/issues/339153

As of the time of posting this, we have a couple weeks before the release critical changes are restricted. If at all possible, let's get those done as soon as possible.

# Blockers

If you were pinged or know of any blocking issues for NixOS 24.11, please submit them in the issue tracker and place them into the [24.11 Blockers project](https://github.com/orgs/NixOS/projects/80/views/1).

# Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

# Desktop environments

- [x] Cinnamon: @bobby285271 @mkg20001
- [x] DDE: @wineee
- [x] Enlightenment: @NixOS/enlightenment
- [x] GNOME: @NixOS/gnome @bobby285271 @dasj19
- [x] Lomiri: @OPNA2608
- [x] Lumina: @NixOS/lumina
- [x] LXQt: @NixOS/lxqt
- [x] MATE: @bobby285271 @johannesloetzsch @romildo
- [x] Pantheon: @NixOS/pantheon
- [x] Qt / KDE: @NixOS/qt-kde @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000
- [x] Xfce: @bobby285271 @romildo @muscaln

# Platforms

- [ ] Darwin: @NixOS/darwin-maintainers

# Languages ecosystem

- [x] BEAM: @NixOS/beam @minijackson
- [x] C: @matthewbauer @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter
- [x] Dhall: @Gabriella439 @ehmry
- [x] Go: @NixOS/golang
- [ ] Haskell: @NixOS/haskell
- [x] lisp: @NixOS/lisp @hraban
- [x] lua: @NixOS/lua
- [ ] Node.js: @winterqt
- [x] OCaml: @NixOS/ocaml
- [ ] Perl: @stigtsp @marcusramberg @zakame
- [ ] PHP: @NixOS/php @piotrkwiecinski
- [x] Python: @mweinelt @natsukium
- [x] R: @b-rodrigues @bcdarwin @jbedo @Kupac
- [x] Rust: @NixOS/rust
- [ ] Zig: @figsoda

# Compilers, build systems

- [ ] Bazel: @mboes @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec
- [ ] LLVM: @NixOS/llvm

# Programs

- [ ] CloudPosse: @dudymas
- [x] Geospatial: @NixOS/geospatial @autra @l0b0
- [ ] Lix ecosystem: @RaitoBezarius @Qyriad

# Modules

- [ ] ACME: @aanderse @arianvp @emilazy @flokli @m1cr0man
- [ ] systemd: @NixOS/systemd

# Core

- [ ] Docs: @NixOS/documentation-team
- [ ] Marketing: @garbas @tomberek
- [x] Module system: @infinisil @roberth
- [x] Nix/nix-cli ecosystem: @NixOS/nix-team
- [ ] NixOS tests: @tfc

# Everyone Else

@NixOS/nixpkgs-committers @NixOS/release-engineers

# Finally

No issue is too big or too small, but let's remember that we are all working on the project voluntarily in our free time here, so let's focus on issues that can be realistically addressed in the remaining time before the release.

We thank everyone for their contribution!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344920
