From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 3.0 -> 6.0
Date: Fri, 19 Jul 2024 12:54:29 +0000
Message-ID: <328308.rc1684338603@nixpkgs.nixlore.dev>
In-Reply-To: <328308.patch.11d408fef9c7@nixpkgs.nixlore.dev>
References: <328308@nixpkgs.nixlore.dev> <328308.patch.11d408fef9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328308#discussion_r1684338603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/sv-lang/default.nix b/pkgs/applications/science/electronics/sv-lang/default.nix
> @@ -55,14 +39,11 @@ stdenv.mkDerivation rec {
> [...]
> -    fmt_9
> +    fmt_10
>    ];
>  
> -  # TODO: a mysterious linker error occurs when building the unittests on darwin.
> -  # The error occurs when using catch2_3 in nixpkgs, not when fetching catch2_3 using CMake
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = true;

Did you try Darwin?
