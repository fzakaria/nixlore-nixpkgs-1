From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] doc: remove references to mdDoc in the manual
Date: Mon, 01 Apr 2024 16:56:26 +0000
Message-ID: <300738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300738
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Since https://github.com/NixOS/nixpkgs/pull/237557 was merged, lib.mdDoc has been a no-op. Let's remove the manual entries that recommend it.

The tracking issue is #300735.

## Things done

- [x] `nix-build doc/default.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300738
base-commit: 10d3c44cc20d3b7deeda6ce41381d518550b12c6
