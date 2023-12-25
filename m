From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_mullvad_2023.5_=E2=86=92_2023.6?=
Date: Mon, 25 Dec 2023 12:05:27 +0000
Message-ID: <276694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276694
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: mullvad
- Latest released version: 2023.6

- Current version on the unstable channel: 2023.5
- Current version on the stable/release channel: 2023.5

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

I tried doing the update myself but ran into a build issue with the `libwg` dependency that I'm not familiar enough with Go and Nixpkgs tooling for it to resolve:
```
➜ nix log /nix/store/an96p3k9gkn5ik7ys309d3zn32rzmd9q-libwg-2023.6-go-modules.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/rbb13yf2i90j9j0nar9rjl384x0p45mp-source
source root is source/wireguard/libwg
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
go: downloading golang.zx2c4.com/wireguard v0.0.0-20220703234212-c31a7b1ab478
go: downloading golang.org/x/sys v0.0.0-20220808155132-1c4a2a72c664
go: downloading golang.org/x/crypto v0.0.0-20220722155217-630584e8d5aa
go: downloading golang.org/x/net v0.0.0-20220809184613-07c6da5e1ced
go: github.com/mullvad/mullvadvpn-app/wireguard/libwg imports
        golang.zx2c4.com/wireguard/tun imports
        golang.zx2c4.com/wintun: missing go.sum entry for module providing package golang.zx2c4.com/wintun (imported by golang.zx2c4.com/wireguard/tun); to add:
        go get golang.zx2c4.com/wireguard/tun@v0.0.0-20220703234212-c31a7b1ab478
```
I've pushed my changes from the attempt in case it's helpful: https://msfjarvis.dev/g/nixpkgs/5c5b8e3d588e

**Notify maintainers**

@cole-h

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276694
