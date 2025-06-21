From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021: 2021.13.0 -> 2021.12.0
Date: Sat, 21 Jun 2025 14:36:53 +0000
Message-ID: <418720.rc2160053682@nixpkgs.nixlore.dev>
In-Reply-To: <418720.rc2160042087@nixpkgs.nixlore.dev>
References: <418720@nixpkgs.nixlore.dev> <418720.rc2160042087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418720#discussion_r2160053682
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbb_2021/package.nix b/pkgs/by-name/tb/tbb_2021/package.nix
> @@ -9,7 +9,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2021.13.0";
> +  version = "2021.12.0";

I agree. I approve the changes but don't have merge rights.

Ultimately the macOS TBB build needs to be investigated by someone knowledgeable about nix on Darwin because this issue with segfaults has happened a few times before. I noted when I encountered it previously that the segfaults don't happen with the homebrew TBB so there is probably something wrong with how we are packaging it.
