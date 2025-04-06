From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove CUDA 11?
Date: Sun, 06 Apr 2025 10:07:08 +0000
Message-ID: <396522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396522
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `nix search` still prints the warning `trace: evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information`. Since breaking changes for 25.05 will be restricted quite soon (#393359), and CUDA 11 [is still present](https://github.com/NixOS/nixpkgs/blob/b6c98ba25ec4e850ccd5de124b0e045552df001b/pkgs/top-level/all-packages.nix#L3119-L3128), I'm filing this in case the removal of CUDA 11 has been forgotten.

Apologies if there is already an issue/PR open for this, or if y'all are already on top of it!

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396522
