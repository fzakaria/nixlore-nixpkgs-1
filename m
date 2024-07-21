From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purescript: unbreak package by fixing imports for new mtl
Date: Sun, 21 Jul 2024 19:58:35 +0000
Message-ID: <328896.rc1685803217@nixpkgs.nixlore.dev>
In-Reply-To: <328896.patch.6bdcad109f29@nixpkgs.nixlore.dev>
References: <328896@nixpkgs.nixlore.dev> <328896.patch.6bdcad109f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328896#discussion_r1685803217
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -248978,7 +248978,6 @@ self: {
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

Also drop this line to enable hydra builds.
