From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Mon, 08 Apr 2024 02:17:58 +0000
Message-ID: <302397.rc1555156527@nixpkgs.nixlore.dev>
In-Reply-To: <302397.rc1555088057@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.rc1555088057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1555156527
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tiramisu";
> -  version = "2.0.20211107";
> +  version = "unstable-2023-03-29";

The author of #234201, @7c6f434c, may I ask for your help?
