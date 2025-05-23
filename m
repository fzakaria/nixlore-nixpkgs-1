From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `finalAttrs` pattern on a subset of packages
Date: Fri, 23 May 2025 05:35:45 +0000
Message-ID: <410016.rc2103837110@nixpkgs.nixlore.dev>
In-Reply-To: <410016.rc2103831038@nixpkgs.nixlore.dev>
References: <410016@nixpkgs.nixlore.dev> <410016.rc2103831038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410016#discussion_r2103837110
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
> @@ -7,7 +7,7 @@
>    stdenv,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

It's not useful at this point. I've just added it for consistency. Do you want me to remove it?
