From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] re-isearch: clean up & add updateScript
Date: Sat, 05 Jul 2025 14:38:15 +0000
Message-ID: <422668.rc2187334047@nixpkgs.nixlore.dev>
In-Reply-To: <422668.patch.03a6840c51d8@nixpkgs.nixlore.dev>
References: <422668@nixpkgs.nixlore.dev> <422668.patch.03a6840c51d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422668#discussion_r2187334047
X-GitHub-Login: Aleksanaa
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

So `finalAttrs` is unused
