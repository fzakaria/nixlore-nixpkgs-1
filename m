From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_0.9.1_=E2=86=92_1.4.0?=
Date: Tue, 25 Jun 2024 22:08:10 +0000
Message-ID: <267315.rc1653632151@nixpkgs.nixlore.dev>
In-Reply-To: <267315.r2139964829@nixpkgs.nixlore.dev>
References: <267315@nixpkgs.nixlore.dev> <267315.r2139964829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267315#discussion_r1653632151
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/martin/default.nix b/pkgs/servers/geospatial/martin/default.nix
> @@ -2,16 +2,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "martin";
> -  version = "0.9.1";
> +  version = "0.14.0";

Commit message of d687067b807b1c78d21f7bed0d0c9db5a52404b2 indicates version `0.13.0`, but title of this draft PR and content of d687067b807b1c78d21f7bed0d0c9db5a52404b2 both indicate `0.14.0`.
