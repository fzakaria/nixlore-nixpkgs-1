From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otto-matic: 4.0.1 -> unstable-2023-11-13
Date: Tue, 20 Feb 2024 22:24:24 +0000
Message-ID: <285649.rc1496613509@nixpkgs.nixlore.dev>
In-Reply-To: <285649.patch.4dd2148ca611@nixpkgs.nixlore.dev>
References: <285649@nixpkgs.nixlore.dev> <285649.patch.4dd2148ca611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285649#discussion_r1496613509
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/otto-matic/default.nix b/pkgs/games/otto-matic/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "OttoMatic";
> -  version = "4.0.1";
> +  version = "unstable-2023-11-13";

maybe we should change updater  script, otherwise @r-ryantm will downgrade it back to 4.0.1

also technically version should be `4.0.1-unstable-2023-11-13`
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
