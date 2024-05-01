From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Wed, 01 May 2024 17:37:51 +0000
Message-ID: <308276.rc1586552203@nixpkgs.nixlore.dev>
In-Reply-To: <308276.rc1586536716@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.rc1586536716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586552203
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  GHC_VERSIONS = haskellPackages.ghc.version;
> +
> +  nativeBuildInputs = with haskellPackages; [
> +    ghc
> +    cabal-install
> +    hpack
> +  ];

I'm fine with removing them as soon as they start causing issues; for now they do work so why have less checks when we can have more ;) 

Thank you for building this!
