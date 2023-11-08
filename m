From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: fix build & misc cleanups
Date: Wed, 08 Nov 2023 23:49:15 +0000
Message-ID: <263916.rc1387320173@nixpkgs.nixlore.dev>
In-Reply-To: <263916.patch.7c9a659c8540@nixpkgs.nixlore.dev>
References: <263916@nixpkgs.nixlore.dev> <263916.patch.7c9a659c8540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263916#discussion_r1387320173
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/openrussian-cli/default.nix b/pkgs/misc/openrussian-cli/default.nix
> @@ -6,13 +6,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname   = "openrussian-cli";
> -  version = "1.0.0";
> +  version = "unstable-2023-10-06";

```suggestion
  version = "1.0.0-unstable-2023-10-06";
```
