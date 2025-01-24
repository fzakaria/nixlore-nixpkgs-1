From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Fri, 24 Jan 2025 13:40:25 +0000
Message-ID: <376386.rc1928693964@nixpkgs.nixlore.dev>
In-Reply-To: <376386@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1928693964
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdb/default.nix b/pkgs/development/python-modules/nbdb/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  disabledTests = [
> +    # flaky
> +    "test_write_in_background"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

This is set by default for all python packages, so you can drop it.
