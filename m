From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnix: init at 1.0.3
Date: Tue, 01 Apr 2025 13:33:24 +0000
Message-ID: <385761.rc2022869052@nixpkgs.nixlore.dev>
In-Reply-To: <385761.patch.84f6e47e3101@nixpkgs.nixlore.dev>
References: <385761@nixpkgs.nixlore.dev> <385761.patch.84f6e47e3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385761#discussion_r2022869052
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnix/package.nix b/pkgs/by-name/om/omnix/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  installShellFiles,
> +  openssl,
> +  cachix,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
