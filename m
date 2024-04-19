From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Fri, 19 Apr 2024 13:25:27 +0000
Message-ID: <305068.rc1572370200@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#discussion_r1572370200
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -40,5 +40,4 @@ self: super: {
>    # Unofficial fork until PRs are merged https://github.com/pcapriotti/optparse-applicative/pulls/roberth
>    # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
>    hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
> -

This change seems unneccessary now.
