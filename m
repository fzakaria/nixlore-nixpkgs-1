From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: 2.10.0 -> 2.14.2
Date: Fri, 20 Sep 2024 10:36:00 +0000
Message-ID: <343225.rc1768382346@nixpkgs.nixlore.dev>
In-Reply-To: <343225.rc1768375130@nixpkgs.nixlore.dev>
References: <343225@nixpkgs.nixlore.dev> <343225.rc1768375130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343225#discussion_r1768382346
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -35,15 +35,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ nodejs_22 ];
>  
> -  pnpmWorkspace = "@astrojs/language-server";
> +  # Must specify to download dependencies for its dependencies (required for worspace with yaml2ts)

absolutely... I'm going to fix ^^. Ty
