From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 08:32:38 +0000
Message-ID: <422670.rc2204212890@nixpkgs.nixlore.dev>
In-Reply-To: <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2204212890
X-GitHub-Login: GrimmTheShrimp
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

The 1.0.6 version is *ancient* (Oct 2017). You are likely the first person to care about this package again. You could consider adding yourself to maintainers, as well as adding an update script (`passthru.updateScript = nix-update-script { };`) to make sure this package won't be forgotten about again. Of course, there is no obligation to commit to being a maintainer, just something to consider.
