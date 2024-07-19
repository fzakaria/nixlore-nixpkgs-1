From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 22:16:43 +0000
Message-ID: <328519.rc1685050638@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189438144@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189438144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685050638
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,81 @@
> +{ fetchFromGitHub, stdenv, lib, go, ... }:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "go-encore";
> +  version = "1.22";

Version is missing the patch number as published on https://github.com/encoredev/go/releases/tag/encore-go1.22.0
```suggestion
  version = "1.22.0";
```
