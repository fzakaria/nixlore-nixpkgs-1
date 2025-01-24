From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Fri, 24 Jan 2025 13:30:36 +0000
Message-ID: <376386.rc1928681328@nixpkgs.nixlore.dev>
In-Reply-To: <376386@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1928681328
X-GitHub-Login: GaetanLepage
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

```suggestion
    changelog = "https://github.com/PerchunPak/nixpkgs-updaters-library/blob/v${version}/CHANGELOG.md";
```
Better not to rely on `src.rev` here.
