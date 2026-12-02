From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add passthru.binlore for passwd
Date: Wed, 02 Dec 2026 17:16:28 +0000
Message-ID: <342536.rc4773329763@nixpkgs.nixlore.dev>
In-Reply-To: <342536.rc4077802059@nixpkgs.nixlore.dev>
References: <342536@nixpkgs.nixlore.dev> <342536.rc4077802059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342536#discussion_r4773329763
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
> @@ -142,6 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    passthru = {
> +    # Nothing in passwd --help or passwd’s man page mentions anything about
> +    # passwd executing its arguments.
> +    binlore.out = binlore.synthesize shadow ''

Done.
