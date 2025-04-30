From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Wed, 30 Apr 2025 22:22:47 +0000
Message-ID: <393173.rc2069558640@nixpkgs.nixlore.dev>
In-Reply-To: <393173.patch.7b6b40975526@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev> <393173.patch.7b6b40975526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#discussion_r2069558640
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -69,47 +70,54 @@ stdenv.mkDerivation rec {
> [...]
> -    help2man
> -    groff
> -    t1utils
> -    boehmgc
> -    rsync
>    ];
>  
>    autoreconfPhase = "NOCONFIGURE=1 sh autogen.sh";

The package comes with the configure scripts generated, this and `autoreconfHook` can be removed
