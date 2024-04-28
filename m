From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathemagix: add configure parameters
Date: Sun, 28 Apr 2024 22:58:06 +0000
Message-ID: <307556.rc1582430325@nixpkgs.nixlore.dev>
In-Reply-To: <307556.patch.cfb7448bf3bb@nixpkgs.nixlore.dev>
References: <307556@nixpkgs.nixlore.dev> <307556.patch.cfb7448bf3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307556#discussion_r1582430325
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -8,6 +8,18 @@
>    libtool,
>    gmp,
>    mpfr,
> +  enable-algebramix ? true,

1. As far as I remember, the current status quo is to use camelCase (`enableAlgebramix`)
2. https://github.com/NixOS/rfcs/pull/169 suggests snake case (`enable_algebramix`), because Bash has some problems with hyphenated names.
