From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.kmonad: unbreak
Date: Wed, 15 Nov 2023 05:58:05 +0000
Message-ID: <267450.rc1393679804@nixpkgs.nixlore.dev>
In-Reply-To: <267450.rc1393428852@nixpkgs.nixlore.dev>
References: <267450@nixpkgs.nixlore.dev> <267450.rc1393428852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267450#discussion_r1393679804
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -179899,14 +179899,13 @@ self: {
>           base cereal lens megaparsec mtl optparse-applicative resourcet rio
>           template-haskell time unix unliftio
>         ];
> +       libraryToolDepends = [ pkgs.git ];

I did add that line manually. Sorry, I don't really know how things work yet—very new to nix—and am just waddling around in the darkness :)

I'll push a fix
