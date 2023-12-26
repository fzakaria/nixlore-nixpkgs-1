From: "felixonmars" <felixonmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fsType="overlay" should generate dependencies for lowerdir, upperdir, and workdir automatically
Date: Tue, 26 Dec 2023 09:38:04 +0000
Message-ID: <276886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276886
X-GitHub-Login: felixonmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently we have to repeat the values as the examples in https://github.com/NixOS/nixpkgs/blob/d33f2cd4703abe97ea4c197f6c123152c208c9a5/nixos/modules/installer/netboot/netboot.nix#L64-L78 shows. Probably this should be automated to save some redundancy and possible configuration mistakes?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276886
