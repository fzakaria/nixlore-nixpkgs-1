From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxgw-fusionkai: init at 24.134
Date: Sun, 01 Sep 2024 11:15:19 +0000
Message-ID: <335959.rc1740075845@nixpkgs.nixlore.dev>
In-Reply-To: <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
References: <335959@nixpkgs.nixlore.dev> <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335959#discussion_r1740075845
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lxgw-fusionkai";
> +  version = "v24.134";

`version` should not contain the `v` prefix.
