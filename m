From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: 1.0.94 -> 1.0.131
Date: Sun, 01 Dec 2024 06:08:02 +0000
Message-ID: <360528.rc1864749184@nixpkgs.nixlore.dev>
In-Reply-To: <360528.rc1864736044@nixpkgs.nixlore.dev>
References: <360528@nixpkgs.nixlore.dev> <360528.rc1864736044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360528#discussion_r1864749184
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxx-rs/package.nix b/pkgs/by-name/cx/cxx-rs/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.0.131";
>  
>    src = fetchFromGitHub {
>      owner = "dtolnay";
>      repo = "cxx";
>      rev = version;
> -    sha256 = "sha256-h6TmQyxhoOhaAWBZr9rRPCf0BE2QMBIYm5uTVKD2paE=";
> +    sha256 = "sha256-KQlbJvULdc94SM0sx6JtukZPpaX4Gojc6Qgr20V3/VI=";

I'm sorry, but I won't wait ~20 instead of ~6 hours more for CI just for this small fix. I don't even maintain or care too much for this package, I just ran into this need of updating by chance.
