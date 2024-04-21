From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtf-cpp: add darwin support
Date: Sun, 21 Apr 2024 08:25:52 +0000
Message-ID: <305474.rc1573669496@nixpkgs.nixlore.dev>
In-Reply-To: <305474.rc1573641182@nixpkgs.nixlore.dev>
References: <305474@nixpkgs.nixlore.dev> <305474.rc1573641182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305474#discussion_r1573669496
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

thank you, that's was pretty much my question. is it documented anywhere ?
