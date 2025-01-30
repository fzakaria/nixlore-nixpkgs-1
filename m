From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 24.11.0 -> 25.01.0
Date: Thu, 30 Jan 2025 14:04:52 +0000
Message-ID: <377963.rc1935669170@nixpkgs.nixlore.dev>
In-Reply-To: <377963.rc1935631297@nixpkgs.nixlore.dev>
References: <377963@nixpkgs.nixlore.dev> <377963.rc1935631297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377963#discussion_r1935669170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
> @@ -13,13 +13,13 @@
> [...]
>    pname = "wxmaxima";
> -  version = "24.11.0";
> +  version = "25.01.0";
>  
>    src = fetchFromGitHub {
>      owner = "wxMaxima-developers";
>      repo = "wxmaxima";
>      rev = "Version-${finalAttrs.version}";

> lets change to tag while we're at it

It is not that important IMO, a tree-wide PR would be much more efficient.
