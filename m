From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Fri, 23 May 2025 11:35:03 +0000
Message-ID: <305958.rc2104403481@nixpkgs.nixlore.dev>
In-Reply-To: <305958.rc2020242892@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev> <305958.rc2020242892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#discussion_r2104403481
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -590,6 +597,7 @@ stdenv.mkDerivation ({
>    installPhase = ''
>      runHook preInstall
>  
> +    mkdir $out

I've deleted this. I can't recall why I needed it. Maybe I'll figure it out when testing this PR
