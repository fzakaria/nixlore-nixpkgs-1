From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installer/sd-card: add rootVolumeLabel option
Date: Thu, 19 Sep 2024 10:55:12 +0000
Message-ID: <343003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343003
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/installer/sd-card: add rootVolumeLabel option

For recovering a NixOS system, the recovery media (pendrive, SDCard) must have a different volume label than the host NixOS to avoid volume label conflict. The proposed option enables customizing the volume label for the recovery media [or anything else].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/343003
base-commit: 0329ca55fe16e50fa0afcba4fc6ec80848999007
