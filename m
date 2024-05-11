From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 06:08:18 +0000
Message-ID: <310343.rc1597365071@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.0c4afba0b342@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.0c4afba0b342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597365071
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
> @@ -0,0 +1,21 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: with self; {
> +
> +  g3po = callPackage ./extensions/g3po{ };

formatting nit
```suggestion
  g3po = callPackage ./extensions/g3po { };
```
