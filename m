From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.ghc98: fix singletons packages
Date: Sat, 29 Jun 2024 01:30:33 +0000
Message-ID: <323273.rc1659462166@nixpkgs.nixlore.dev>
In-Reply-To: <323273.patch.45c7333061d2@nixpkgs.nixlore.dev>
References: <323273@nixpkgs.nixlore.dev> <323273.patch.45c7333061d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323273#discussion_r1659462166
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -125,6 +125,7 @@ extra-packages:
>    - ShellCheck == 0.9.0                 # 2024-03-21: pinned by haskell-ci
>    - versions < 6                        # 2024-04-22: required by spago-0.21
>    - fsnotify < 0.4                      # 2024-04-22: required by spago-0.21
> +  - th-desugar == 1.16                  # 2024-06-28: preserve for GHC 9.8

I hope this is the correct way to force a specific version into hackage-packages.nix :+1:
