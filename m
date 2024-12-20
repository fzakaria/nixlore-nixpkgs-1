From: "sjdwhiting" <sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdal : openexr is EOL. Use openexr_3 instead
Date: Fri, 20 Dec 2024 19:52:59 +0000
Message-ID: <366916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366916
X-GitHub-Login: sjdwhiting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`gdal` is currently using `openexr` which uses version 2.5.10 and is no longer being updated
`openexr_3` is the most up to date version and should, if possible, be used instead. 

### Relevant Packages
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/openexr/default.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/openexr/3.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/gdal/default.nix

### OpenEXR Releases
https://github.com/AcademySoftwareFoundation/openexr/blob/main/CHANGES.md

### Notify Geospatial Team and Maintainers
@autra @imincik @l0b0 @nh2 @nialov @sikmir @willcohen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366916
