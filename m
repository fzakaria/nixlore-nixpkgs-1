From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catnap: init at 0-unstable-2024-11-19, nixos/tests: catnap
Date: Sat, 24 May 2025 17:31:59 +0000
Message-ID: <410591.rc2105890761@nixpkgs.nixlore.dev>
In-Reply-To: <410591.patch.c48029afa169@nixpkgs.nixlore.dev>
References: <410591@nixpkgs.nixlore.dev> <410591.patch.c48029afa169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410591#discussion_r2105890761
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catnap/package.nix b/pkgs/by-name/ca/catnap/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  ];
> +
> +  # Tests don't run inside the sandbox they need a nixos system
> +  doCheck = false; # false is the default
> +  passthru.tests.nixosTest = nixosTests.catnap;
> +
> +  meta = {
> +    description = "A highly customizable systemfetch written in nim";

no cangelog as no tags
