From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fits-cloudctl: 0.12.19 -> 0.12.20
Date: Mon, 03 Jun 2024 17:21:14 +0000
Message-ID: <316921.rc1624811655@nixpkgs.nixlore.dev>
In-Reply-To: <316921.patch.10a18145b5b7@nixpkgs.nixlore.dev>
References: <316921@nixpkgs.nixlore.dev> <316921.patch.10a18145b5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316921#discussion_r1624811655
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fits-cloudctl/default.nix b/pkgs/tools/admin/fits-cloudctl/default.nix
> @@ -5,19 +5,19 @@
>  
>  buildGoModule rec {
>    pname = "fits-cloudctl";
> -  version = "0.12.19"; # also update these 3 vars:
> -  gitversion = "tags/v0.12.19-0-g0a0d89a"; # git describe --long --all
> +  version = "0.12.20"; # also update these 3 vars:
> +  gitversion = "tags/v0.12.20-0-g0a0d89a"; # git describe --long --all

gitversion is wrong.
