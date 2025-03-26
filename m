From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 26 Mar 2025 10:03:18 +0000
Message-ID: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are @leona-ya and @RossComputerGuy, the release managers for NixOS 25.05 ("Warbler").

We're happy to announce the kickoff of the release schedule. So, it's time to discuss the feature freeze. We want to ensure that this release is as stable and reliable as possible, and your contributions are crucial to achieving that goal, here are the two upcoming dates in that context:

* **2025-04-09** Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
* **2025-04-23** Restrict all breaking changes

The first restriction will be in place quite soon, therefore, we encourage all teams to check in now and mention possible blockers, so we get a good overview of what's ahead.

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [25.05 Blockers project](https://github.com/orgs/NixOS/projects/93).

## Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

## Core

- [x] Module system: @infinisil, @roberth
- [x] stdenv: @NixOS/stdenv, @Artturin, @emilazy, @Ericson2314, @philiptaron, @reckenrode, @RossComputerGuy
- [ ] systemd: @NixOS/systemd
- [ ] NixOS tests: @tfc

## Platforms

- [x] Darwin: @NixOS/darwin-core, @emilazy, @reckenrode, @toonn

## Languages Ecosystem

- [x] BEAM (Erlang): @NixOS/beam, @ankhers, @Br1ght0ne, @DianaOlympos, @gleber, @happysalada, @minijackson, @yurrriq
- [ ] C: @matthewbauer, @Mic92
- [ ] Coq: @CohenCyril, @Zimmi48, @siraben, @vbgl, @Alizter, @stepbrobd
- [x] Dhall: @Gabriella439, @ehmry
- [x] Go: @NixOS/golang, @kalbasit, @katexochen, @Mic92, @zowoq, @qbit, @mfrw
- [x] Haskell: @NixOS/haskell, @cdepillabout, @maralorn, @sternenseemann
- [x] Java: @NixOS/java, @chayleaf, @FliegendeWurst, @Infinidoge, @tomodachi94
- [x] lisp: @NixOS/lisp, @7c6f434c, @lukego, @nagy, @Uthar, @hraban
- [x] lua: @NixOS/lua
- [x] Node.js: @winterqt
- [x] OCaml: @NixOS/ocaml, @Alizter
- [ ] Perl: @stigtsp, @marcusramberg, @zakame
- [x] PHP: @NixOS/php, @aanderse, @drupol, @Ma27, @piotrkwiecinski, @talyz
- [x] Python: @mweinelt, @natsukium
- [x] R: @b-rodrigues, @bcdarwin, @jbedo, @Kupac
- [ ] Ruby: 
- [ ] Rust: @NixOS/rust, @figsoda, @Mic92, @tjni, @winterqt, @zowoq
- [x] Zig: @figsoda, @RossComputerGuy

## Compilers, build systems

- [x] Android: @NixOS/android, @adrian-gierakowski, @hadilq, @johnrtitor, @numinit, @RossComputerGuy
- [ ] Bazel: @mboes, @uri-canva, @avdv, @olebedev, @groodt, @aherrmann, @ylecornec
- [x] LLVM: @NixOS/llvm, @dtzWill, @Ericson2314, @lovek323, @alyssais, @RossComputerGuy, @rrbutani, @sternenseemann

## Desktop environments

- [x] Cinnamon: @bobby285271, @mkg20001
- [x] DDE: @wineee
- [x] Enlightenment: @NixOS/enlightenment, @romildo
- [x] GNOME: @NixOS/gnome, @bobby285271, @hedning, @jtojnar, @dasj19
- [x] Hyprland: @NixOS/hyprland, @donovanglover, @fufexan, @johnrtitor, @khaneliman, @NotAShelf
- [ ] Lomiri: @OPNA2608
- [x] Lumina: @NixOS/lumina, @romildo
- [x] LXQt: @NixOS/lxqt, @romildo
- [x] MATE: @bobby285271, @johannesloetzsch, @romildo
- [x] Pantheon: @NixOS/pantheon, @davidak, @bobby285271
- [x] Qt / KDE: @NixOS/qt-kde, @ilya-fedin, @K900, @LunNova, @mjm, @NickCao, @SuperSandro2000, @ttuegel
- [x] Xfce: @bobby285271, @romildo, @muscaln

## Programs

- [x] ACME: @aanderse, @arianvp, @emilazy, @flokli, @m1cr0man
- [ ] CloudPosse: @dudymas
- [x] Geospatial: @NixOS/geospatial, @autra, @imincik, @l0b0, @nh2, @nialov, @sikmir, @willcohen
- [x] Lix ecosystem: @RaitoBezarius, @Qyriad
- [x] Nix/nix-cli ecosystem: @NixOS/nix-team
- [x] PostgreSQL: @thoughtpolice, @Ma27, @wolfgangwalther
- [x] Xen Project Hypervisor: @NixOS/xen-project, @hehongbo, @CertainLach, @SigmaSquadron

## Everyone else:

@NixOS/nixpkgs-committers, @NixOS/release-engineers

- [x] Docs: @NixOS/documentation-team
- [x] Marketing: @tomberek

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393359
