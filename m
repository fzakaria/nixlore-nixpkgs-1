From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.13 -> 51.15; add Gliczy as maintainer
Date: Wed, 13 Nov 2024 17:43:03 +0000
Message-ID: <353501.rc1840908941@nixpkgs.nixlore.dev>
In-Reply-To: <353501.patch.b1a9ea361136@nixpkgs.nixlore.dev>
References: <353501@nixpkgs.nixlore.dev> <353501.patch.b1a9ea361136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353501#discussion_r1840908941
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
> @@ -25,17 +24,18 @@
> [...]
>    pname = "bottles-unwrapped";
> -  version = "51.13";
> +  version = "51.15";
>  
>    src = fetchFromGitHub {
>      owner = "bottlesdevs";
>      repo = "bottles";
>      rev = version;

You can also switch this to `refs/tags/${version}` while you're at it. Not a blocker, but would be nice to get it out of the way.
