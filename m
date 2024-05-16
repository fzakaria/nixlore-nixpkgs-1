From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Thu, 16 May 2024 23:52:50 +0000
Message-ID: <310343.rc1604189307@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.0c4afba0b342@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.0c4afba0b342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1604189307
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
> @@ -0,0 +1,14 @@
> +{ lib, newScope, callPackage, ghidra }:
> +
> +lib.makeScope newScope (self: {
> +  inherit (callPackage ./build-extension.nix { inherit ghidra; }) buildGhidraExtension buildGhidraScripts;
> +

Would you please change this list to be sorted alphabetically
