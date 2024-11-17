From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleanup overrides after linked pulls made it to hackage
Date: Sun, 17 Nov 2024 07:33:17 +0000
Message-ID: <356650.rc1845318467@nixpkgs.nixlore.dev>
In-Reply-To: <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
References: <356650@nixpkgs.nixlore.dev> <356650.patch.56fec67eb1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356650#discussion_r1845318467
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -882,9 +876,6 @@ self: super: {
>    # https://github.com/nomeata/tasty-expected-failure/issues/21
>    tasty-expected-failure = dontCheck super.tasty-expected-failure;
>  
> -  # Waiting on https://github.com/RaphaelJ/friday/pull/36
> -  friday = doJailbreak super.friday;

One test fails with a mismatch versus expected value so this is still broken but the jailbreak does nothing, at least in 9.6 & 9.8
