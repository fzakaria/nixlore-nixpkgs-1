From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtf-cpp: add darwin support
Date: Sun, 21 Apr 2024 08:13:25 +0000
Message-ID: <305474.rc1573666189@nixpkgs.nixlore.dev>
In-Reply-To: <305474.rc1573641182@nixpkgs.nixlore.dev>
References: <305474@nixpkgs.nixlore.dev> <305474.rc1573641182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305474#discussion_r1573666189
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix b/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>      description = "A library of exchange-correlation functionals with arbitrary-order derivatives";
>      homepage = "https://github.com/rcsb/mmtf-cpp";
>      license = licenses.mit;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

I am pro BSD support, it's just there is no evidence that it works on BSD's.

Maybe to be more specific, it was obvious to me that we want all platforms but it may or may not work on platforms other than what CI builds. In those cases do we want to guess for the best or list what we know for sure ?
