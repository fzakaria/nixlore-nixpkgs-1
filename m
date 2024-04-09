From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Tue, 09 Apr 2024 02:14:39 +0000
Message-ID: <302397.rc1556749918@nixpkgs.nixlore.dev>
In-Reply-To: <302397.rc1555088057@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.rc1555088057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1556749918
X-GitHub-Login: JohnRTitor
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

Something along the lines of `2.0.20240408-unstable` would be more consistent with the upstream versioning scheme.
`2.0-unstable-YYYY-MM-DD` is also a viable option that is consistent with Nix versioning scheme. 

And in both cases, add a comment in default.nix indicating why it's an unstable release.
