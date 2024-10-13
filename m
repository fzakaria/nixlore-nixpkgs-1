From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: 2.11.11 -> 2.11.14, refactor `meta.maintainers` and quote paths
Date: Sun, 13 Oct 2024 18:53:08 +0000
Message-ID: <348316.rc1798496665@nixpkgs.nixlore.dev>
In-Reply-To: <348316.rc1798471746@nixpkgs.nixlore.dev>
References: <348316@nixpkgs.nixlore.dev> <348316.rc1798471746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348316#discussion_r1798496665
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -22,8 +22,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/Applications
> -    cp -r *.app $out/Applications
> +    mkdir -p "$out/Applications"
> +    cp -r "*.app" "$out/Applications"

You're right, thank you for the review
