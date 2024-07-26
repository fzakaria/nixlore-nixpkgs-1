From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: init at 6.8.4
Date: Fri, 26 Jul 2024 12:33:36 +0000
Message-ID: <329243.rc1692998047@nixpkgs.nixlore.dev>
In-Reply-To: <329243.patch.299747728093@nixpkgs.nixlore.dev>
References: <329243@nixpkgs.nixlore.dev> <329243.patch.299747728093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329243#discussion_r1692998047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +buildNpmPackage rec {

A  bit of style:

```suggestion
}:

buildNpmPackage rec {
```
