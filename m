From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Thu, 08 May 2025 09:21:30 +0000
Message-ID: <402167.rc2079264180@nixpkgs.nixlore.dev>
In-Reply-To: <402167.rc2072424277@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev> <402167.rc2072424277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2079264180
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -55,6 +69,7 @@ rustPlatform.buildRustPackage rec {
>              lib.makeBinPath [
>                cargo
>                gcc
> +              mold # fix fatal error: "unknown command line option: -run"

Yeah, I see what you mean, now. Done.
