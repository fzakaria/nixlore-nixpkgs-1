From: "bea231" <bea231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Itsycal package could not run when installed by Nix
Date: Wed, 29 Jan 2025 00:09:53 +0000
Message-ID: <377645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377645
X-GitHub-Login: bea231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [itsycal](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/it/itsycal/package.nix) package emits an alert "Move Itsycal to the Applications folder" because it [checks](https://www.mowglii.com/itsycal/appfolder.html) if it's installed to the Applications folder or not.

The same version (0.15.5) installed via homebrew runs ok.

```bash
❯ nix --version
nix (Nix) 2.25.3

MacOS Sequoia 15.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377645
