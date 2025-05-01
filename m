From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Thu, 01 May 2025 07:57:33 +0000
Message-ID: <393173.rc2069960792@nixpkgs.nixlore.dev>
In-Reply-To: <393173.rc2069558640@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev> <393173.rc2069558640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#discussion_r2069960792
X-GitHub-Login: FliegendeWurst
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

autoreconfHook is often useful if the configure scripts gets too outdated. Not sure if it is needed in this case however.
