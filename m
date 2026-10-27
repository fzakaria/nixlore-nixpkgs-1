From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/42] treewide: install upstream AppStream metainfo (CMake packages)
Date: Tue, 27 Oct 2026 09:19:22 +0000
Message-ID: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091922.Y5pb4nX2jXIzvtlwhG_kI32VYa3jHirz9VeeG6DDZTA@z>

Expose AppStream files for packages that use CMake. Part of #574149.

Covers:

- `_86box`
- `abaddon`
- `anilibria-winmaclinux`
- `beamerpresenter`
- `beamerpresenter-poppler`
- `bugdom`
- `chatterino2`
- `chatterino7`
- `cro-mag-rally`
- `dhewm3`
- `dolphin-emu`
- `dolphin-emu-primehack`
- `dusklight`
- `edb`
- `eiskaltdcpp`
- `far2l`
- `feather`
- `furnace`
- `gittyup`
- `inochi-session`
- `ioquake3`
- `jazz2`
- `js8call`
- `librum`
- `m8c`
- `mcontrolcenter`
- `media-downloader`
- `monero-gui`
- `nanosaur`
- `nanosaur2`
- `neovim-unwrapped`
- `notepad-next`
- `nvidia-system-monitor-qt`
- `odamex`
- `openomf`
- `orca-slicer`
- `otto-matic`
- `pcsx2`
- `pokefinder`
- `qelectrotech`
- `quassel`
- `quasselClient`
- `rclone-browser`
- `satdump`
- `serious-sam-classic`
- `serious-sam-classic-vulkan`
- `supercell-wx`
- `teeworlds`
- `tev`
- `tic-80`
- `transmission_4-qt`
- `vnote`

Change assisted by Claude.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579597
base-commit: cbd8baf14435e788b7a4f427132b9f90b8ede8d4
