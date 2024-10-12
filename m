From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 16.0.0 -> 16.0.1
Date: Sat, 12 Oct 2024 12:55:42 +0000
Message-ID: <347852.rc1797697929@nixpkgs.nixlore.dev>
In-Reply-To: <347852.rc1796592021@nixpkgs.nixlore.dev>
References: <347852@nixpkgs.nixlore.dev> <347852.rc1796592021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347852#discussion_r1797697929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -46,6 +47,8 @@ rustPlatform.buildRustPackage rec {
>      installManPage topgrade.8
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

We have mix-up date for that. It doesn't require any code changes, works out of the box and can do commits.
