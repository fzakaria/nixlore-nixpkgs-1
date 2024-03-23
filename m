From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: 0.7.9_20230518 -> 0.7.9_20240229
Date: Sat, 23 Mar 2024 17:02:53 +0000
Message-ID: <292671.rc1536662463@nixpkgs.nixlore.dev>
In-Reply-To: <292671.rc1536616426@nixpkgs.nixlore.dev>
References: <292671@nixpkgs.nixlore.dev> <292671.rc1536616426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292671#discussion_r1536662463
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -6,15 +6,15 @@ let
> [...]
> +  version = "0.7.9_20240229";
>  
>    src = fetchFromGitHub {
>      owner = "forthy42";
>      repo = "gforth";
> -    rev = version;
> +    rev = finalAttrs.version;
>      hash = "sha256-rXtmmENBt9RMdLPq8GDyndh4+CYnCmz6NYpe3kH5OwU=";

yes, i know, that's why this is a draft.  the package doesn't build with the new version.
