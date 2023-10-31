From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: QGIS 3.32 -> QGIS 3.34
Date: Tue, 31 Oct 2023 00:21:11 +0000
Message-ID: <264482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264482
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: QGIS
- Latest released version: 3.32

Hi @imincik 

QGIS 3.34 was released on friday. It adds a new dependency for [draco](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/draco/default.nix#L55) . I also added some tweaks to remove unneeded build steps (QGIS Server and tests) and explicitly set build to release mode.

My .nix file is attached.

[unwrapped.zip](https://github.com/NixOS/nixpkgs/files/13210759/unwrapped.zip)



**Notify maintainers**


@imincik
@sikmir
@nh2
@willcohen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264482
