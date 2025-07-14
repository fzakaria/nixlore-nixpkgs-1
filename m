From: "aileot" <aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 14:43:15 +0000
Message-ID: <422670.rc2205121881@nixpkgs.nixlore.dev>
In-Reply-To: <422670.rc2204212890@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.rc2204212890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2205121881
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
> @@ -1,40 +1,50 @@
> [...]
> 
>    meta = {
>      homepage = "https://github.com/simonwhitaker/gibo";
> -    license = lib.licenses.publicDomain;
> +    license = lib.licenses.unlicense;
>      description = "Shell script for easily accessing gitignore boilerplates";
>      platforms = lib.platforms.unix;
>      mainProgram = "gibo";

Added updateScript.
As for becoming a maintainer, I would consider it if I ever send another non-trivial PR to the package.
