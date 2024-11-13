From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 14:56:50 +0000
Message-ID: <355557.rc1840498448@nixpkgs.nixlore.dev>
In-Reply-To: <355557.rc1840491084@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.rc1840491084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1840498448
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -69,5 +69,6 @@ rustPlatform.buildRustPackage rec {
>        NotAShelf
>      ];
>      mainProgram = "anyrun";
> +    badPlatforms = lib.platforms.darwin;

I was on the fence about it.. We do have a couple of linux only dependencies but the derivation was set up with conditionals for platforms already.
