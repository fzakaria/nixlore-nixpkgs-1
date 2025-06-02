From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Mon, 02 Jun 2025 22:57:23 +0000
Message-ID: <413294.rc2122300974@nixpkgs.nixlore.dev>
In-Reply-To: <413294.rc2122130353@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev> <413294.rc2122130353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#discussion_r2122300974
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
> @@ -51,19 +52,20 @@ stdenv.mkDerivation rec {
> [...]
>    propagatedBuildInputs = [ liburcu ];
>  
> +  strictDeps = true;
> +
>    enableParallelBuilding = true;
>  
> -  meta = with lib; {
> +  meta = {

Added the pkg-config stuff, not the updateScript because didn't manage to swap out the source.
