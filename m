From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simulide_1_1_0: 1.1.0-SR0 -> 1.1.0-SR1, set as default; simulide_1_2_0: init at 1.2.0-RC1
Date: Sun, 22 Dec 2024 18:57:26 +0000
Message-ID: <363538.rc1895025740@nixpkgs.nixlore.dev>
In-Reply-To: <363538.rc1895004958@nixpkgs.nixlore.dev>
References: <363538@nixpkgs.nixlore.dev> <363538.rc1895004958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363538#discussion_r1895025740
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -28,11 +29,21 @@ let
>        };
>      };
>      "1.1.0" = rec {
> -      release = "SR0";
> -      rev = "1917";
> +      release = "SR1";
> +      rev = "2005";

I'll consider doing it later, but I think I'll keep it as is for now for parity's sake with fetchbzr.
