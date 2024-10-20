From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [installer] "The installer adds a LaunchDaemon to mount your Nix volume: org.nixos.darwin-store Can I remove it? [y/n]" seems contradictory
Date: Sun, 20 Oct 2024 22:30:25 +0000
Message-ID: <350107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350107
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While running the [installation process](https://nixos.org/download/) on macOS 15.0.1 (24A348) with a pre-existing (but broken) Nix install, I'm prompted:
```
...
The installer adds a LaunchDaemon to mount your Nix volume: org.nixos.darwin-store
Can I remove it?
[y/n]
```
which seems contradictory. On the one hand the installer says it will be adding a LaunchDaemon, but then it asks whether it has permission to "remove it".

### Steps to reproduce
Run `sh <(curl -L https://nixos.org/nix/install)` on macOS 15.0.1 (24A348) with a pre-existing nix install.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

not currently possible -- current nix install is broken

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350107
