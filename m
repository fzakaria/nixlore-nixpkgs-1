From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: remove mdDoc from `nixos/modules`
Date: Mon, 01 Apr 2024 17:50:04 +0000
Message-ID: <300745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300745
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Since https://github.com/NixOS/nixpkgs/pull/237557 was merged, `lib.mdDoc` has been a no-op. Let's remove it.

The tracking issue is #300735.

## Things done

- [x] `nix-build doc/default.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300745
base-commit: d7ebd1563730285df0ce50ecdd61975569ead37f
