From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Sun, 07 Jul 2024 13:32:30 +0000
Message-ID: <323958.rc1667695696@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1667695696
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,72 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  pkgs,

Unused, should be removed.
