From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-info: unstable-2024-01-05 -> 0.0.1
Date: Fri, 03 May 2024 10:41:02 +0000
Message-ID: <308759.rc1589039903@nixpkgs.nixlore.dev>
In-Reply-To: <308759.rc1589034018@nixpkgs.nixlore.dev>
References: <308759@nixpkgs.nixlore.dev> <308759.rc1589034018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308759#discussion_r1589039903
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -1,28 +1,31 @@
> [...]
> +  stdenv.mkDerivation (finalAttrs: {
> +    name = "inotify-info";
> +    inherit (version);
>  
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "inotify-info";
> -  version = "unstable-2024-01-05";
> +    src = fetchurl {

@motiejus the article you have linked is not related to git commit revisions
