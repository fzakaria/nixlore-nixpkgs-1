From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docbook2X `pname` and `directory name` mismatch
Date: Wed, 25 Jun 2025 15:02:24 +0000
Message-ID: <419911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419911
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` of [pkgs/by-name/do/docbook2x/package.nix](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/by-name/do/docbook2x/package.nix#L20) is `docbook2X` but the name of the directory (derivation?) is `docbook2x`.

Can we safely rename `docbook2x` into `docbook2X` (and also rename the folder, obviously) or would that break something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419911
