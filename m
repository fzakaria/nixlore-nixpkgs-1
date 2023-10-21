From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: 23.4.2 -> 23.10.1
Date: Sat, 21 Oct 2023 18:46:46 +0000
Message-ID: <262508.rc1367781600@nixpkgs.nixlore.dev>
In-Reply-To: <262508.patch.77f3a6deb2c6@nixpkgs.nixlore.dev>
References: <262508@nixpkgs.nixlore.dev> <262508.patch.77f3a6deb2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262508#discussion_r1367781600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/trezor-suite/default.nix b/pkgs/applications/blockchains/trezor-suite/default.nix
> @@ -8,7 +8,7 @@
>  
>  let
>    pname = "trezor-suite";
> -  version = "23.4.2";
> +  version = "23.10.1";
>    name = "${pname}-${version}";

All the appimage tools now support pname+version and we no longer need to construct name manually.
