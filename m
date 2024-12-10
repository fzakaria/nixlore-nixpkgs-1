From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Tue, 10 Dec 2024 14:29:15 +0000
Message-ID: <363930.rc1878203232@nixpkgs.nixlore.dev>
In-Reply-To: <363930.patch.14f5d0dd5c89@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.patch.14f5d0dd5c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1878203232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    setuptools-rust
> +    setuptools-scm
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    rustc

Those 3 should probably go to nativeBuildInputs https://github.com/authentik-community/kadmin-rs/blob/main/pyproject.toml#L41
