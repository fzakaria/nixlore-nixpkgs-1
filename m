From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-gnu: use final attrs and no "with"
Date: Mon, 12 May 2025 05:02:19 +0000
Message-ID: <405127.rc2083819062@nixpkgs.nixlore.dev>
In-Reply-To: <405127.rc2082034461@nixpkgs.nixlore.dev>
References: <405127@nixpkgs.nixlore.dev> <405127.rc2082034461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405127#discussion_r2083819062
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcat-gnu/package.nix b/pkgs/by-name/ne/netcat-gnu/package.nix
> @@ -4,21 +4,21 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "netcat-gnu";
>    version = "0.7.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/netcat/netcat-${version}.tar.bz2";
> +    url = "mirror://sourceforge/netcat/netcat-${finalAttrs.version}.tar.bz2";
>      sha256 = "1frjcdkhkpzk0f84hx6hmw5l0ynpmji8vcbaxg8h5k2svyxz0nmm";

Done
