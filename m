From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Fri, 17 Jan 2025 13:27:11 +0000
Message-ID: <374457.rc1920191516@nixpkgs.nixlore.dev>
In-Reply-To: <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1920191516
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1601,48 +1601,32 @@ self: super: {
> [...]
> -          url = "https://github.com/reflex-frp/reflex-dom/commit/df95bfc0b9baf70492f20daddfe6bb180f80c413.patch";
> -          sha256 = "sha256-zkLZtcnfqpfiv6zDEmkZjWHr2b7lOnZ4zujm0/pkxQg=";
> -          relative = "reflex-dom-core";
> -        })
> -      ])
> -    ];
> +      # Tests disabled and broken override needed because of missing lib chrome-test-utils: https://github.com/reflex-frp/reflex-dom/issues/392
> +      # 2022-03-16: Pullrequest for ghc 9 compat https://github.com/reflex-frp/reflex-dom/pull/433

This comment line can be removed, right?
