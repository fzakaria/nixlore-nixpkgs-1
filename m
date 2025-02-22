From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: 5.5.4 -> 5.5.7-unstable-2025-01-25
Date: Sat, 22 Feb 2025 10:26:47 +0000
Message-ID: <383748.rc1966489329@nixpkgs.nixlore.dev>
In-Reply-To: <383748.patch.209af06ac76a@nixpkgs.nixlore.dev>
References: <383748@nixpkgs.nixlore.dev> <383748.patch.209af06ac76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383748#discussion_r1966489329
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
> @@ -10,21 +10,19 @@
>    nodejs,
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage {
>    pname = "dmlive";
> -  version = "5.5.4";
> +  version = "5.5.4-unstable-2025-01-25";

`version` is `5.5.7`: https://github.com/THMonster/Revda/commit/e1c236f6f940443419b6202735b6f8a0c9cdbe8b
