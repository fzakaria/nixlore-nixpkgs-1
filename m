From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Mon, 01 Jan 2024 14:35:32 +0000
Message-ID: <275614.rc1439038746@nixpkgs.nixlore.dev>
In-Reply-To: <275614.patch.36f775a9bcc6@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev> <275614.patch.36f775a9bcc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#discussion_r1439038746
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -147,6 +147,7 @@ extra-packages:
>    - shake-cabal < 0.2.2.3               # 2023-07-01: last version to support Cabal 3.6.*
>    - unix-compat < 0.7                   # 2023-07-04: Need System.PosixCompat.User for git-annex
>    - algebraic-graphs < 0.7              # 2023-08-14: Needed for building weeder < 2.6.0
> +  - fuzzyset == 0.2.4                   # 2023-12-20: Needed for building postgrest

Here also please mention the version number of postgrest.
