From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Mon, 08 Apr 2024 15:07:01 +0000
Message-ID: <302397.rc1556008765@nixpkgs.nixlore.dev>
In-Reply-To: <302397.rc1555088057@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.rc1555088057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1556008765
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

Technically, upstream has 2.0 and _two_ 2.0.X releases based on datestamps. So if we want both to have an unstable word-mark and proper version sorting in case of a plausible 2.0.2024MMDD upstream tag, we need to do this not so nicely looking version with two dates. This is not a question of wording in the documentation, this is a logical implication.

But then the documentation says «should» not «must» for a good reason. So something in the direction of 2.0.20240101-unstable with a comment in the expression would not be completely unreasonable, if people involved with the package agree.
