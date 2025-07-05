From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] re-isearch: clean up & add updateScript
Date: Sat, 05 Jul 2025 14:42:33 +0000
Message-ID: <422668.rc2187340384@nixpkgs.nixlore.dev>
In-Reply-To: <422668.rc2187334047@nixpkgs.nixlore.dev>
References: <422668@nixpkgs.nixlore.dev> <422668.rc2187334047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422668#discussion_r2187340384
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -6,17 +6,18 @@
>    file,
>    libnsl,
>    writableTmpDirAsHomeHook,
> +  nix-update-script,
>  }:
>  
> -stdenv.mkDerivation (finalAttr: {
> +stdenv.mkDerivation (finalAttrs: {

Yes.  Do you want that to be removed?
