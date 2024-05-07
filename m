From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.98.2 -> 0.99
Date: Tue, 07 May 2024 12:46:52 +0000
Message-ID: <309822.rc1592423497@nixpkgs.nixlore.dev>
In-Reply-To: <309822.patch.ea960350b353@nixpkgs.nixlore.dev>
References: <309822@nixpkgs.nixlore.dev> <309822.patch.ea960350b353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309822#discussion_r1592423497
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -30,8 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [ libressl libbsd libevent libuuid libmd zlib ncurses ]
>      ++ lib.optionals stdenv.isDarwin [ libossp_uuid ];
>  
> -  configureFlags = [ "--enable-gotd" ];

ℹ️ _"The `--enable-gotd` ./configure flag has been removed; gotd is now built unconitionally [sic]."_ — [got 0.99 changelog](https://gameoftrees.org/releases/portable/CHANGELOG)
