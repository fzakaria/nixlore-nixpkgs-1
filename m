From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Thu, 02 May 2024 05:58:49 +0000
Message-ID: <307856.rc1587100530@nixpkgs.nixlore.dev>
In-Reply-To: <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1587100530
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:

I ran this new package through `nix run github:NixOS/nixfmt` and the following changes below were made. Might be worthwhile to use what will likely be the standard format. What do you think, @markus-heinrich?
```suggestion
{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
```
