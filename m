From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-23.11: unbreak hopenpgp-tools
Date: Sat, 06 Jan 2024 15:51:03 +0000
Message-ID: <279117.rc1443789739@nixpkgs.nixlore.dev>
In-Reply-To: <279117.rc1443737296@nixpkgs.nixlore.dev>
References: <279117@nixpkgs.nixlore.dev> <279117.rc1443737296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279117#discussion_r1443789739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -152448,7 +152448,6 @@ self: {
>         description = "hOpenPGP-based command-line tools";
>         license = lib.licenses.agpl3Plus;
>         hydraPlatforms = lib.platforms.none;

Shouldn't that be done on master first?
