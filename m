From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Tue, 09 Apr 2024 05:22:42 +0000
Message-ID: <302397.rc1556918889@nixpkgs.nixlore.dev>
In-Reply-To: <302397.rc1555088057@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.rc1555088057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1556918889
X-GitHub-Login: 7c6f434c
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

I would say that 2.0.20240408-unstable is breaking a «should» and representing it as «_faking_ the upstream tag in _their_ date format» not «creating a downstream tag based on upstream tag and date». 

2.0-unstable-X has the ordering drawbacks, although it might be irrelevant for the specific package.
