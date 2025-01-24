From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Fri, 24 Jan 2025 13:32:31 +0000
Message-ID: <376386.rc1928683885@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1928681328@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1928681328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1928683885
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nupd/default.nix b/pkgs/development/python-modules/nupd/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    pytest-cov
> +    pytest-mock
> +  ];
> +
> +  meta = {
> +    description = "Boilerplate-less updater library for Nixpkgs ecosystems";
> +    homepage = "https://github.com/PerchunPak/nixpkgs-updaters-library";
> +    changelog = "https://github.com/PerchunPak/nixpkgs-updaters-library/blob/${src.rev}/CHANGELOG.md";

Good catch! Fixed
