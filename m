From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] azure-cli: move to by-name, nixfmt
Date: Tue, 09 Jul 2024 22:08:29 +0000
Message-ID: <325950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325950
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-cli: move to by-name, nixfmt

* move from top-level to by-name
* run nixfmt on nix files (but not on automated file): extensions-manual.nix, package.nix, python-packages.nix
  I have not included `extensions-generated.nix` at this point in time.

Goal here is minimalist, to just establish a minimal base for a subsequent refactor.

CC @katexochen @obreitwi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325950
base-commit: 025f6d60e320cfab4508b5eee98626cfb7c0362c
