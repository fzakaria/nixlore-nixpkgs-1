From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/deluge: fix package reference
Date: Thu, 28 Nov 2024 13:14:59 +0000
Message-ID: <359841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359841
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/deluge: fix package reference

Current reference is invalid, errors if service is enabled.

Tests OK:

> nix build .#nixosTests.deluge

CC @domenkozar @ebzzry @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359841
base-commit: a04f8743c79181522067bac025431890923b3da1
