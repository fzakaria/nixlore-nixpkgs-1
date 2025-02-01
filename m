From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 01 Feb 2025 23:21:14 +0000
Message-ID: <376800.rc1938363549@nixpkgs.nixlore.dev>
In-Reply-To: <376800.patch.b19d0f6d3d46@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev> <376800.patch.b19d0f6d3d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#discussion_r1938363549
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix

Tested with `nix-build nixos/release.nix -A iso_minimal.x86_64-linux` :x:

```
substituteStream() in derivation bpcacbjwamkxnnsai7azykm61v13y9cg-isolinux.cfg-in: ERROR: pattern @bootRoot@ doesn't match anything in file '/nix/store/bpcacbjwamkxnnsai7azykm61v13y9cg-isolinux.cfg-in'
```
