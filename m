From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlmi-auth: init at 1.0.1
Date: Sat, 27 Jan 2024 18:50:49 +0000
Message-ID: <283964.rc1468553236@nixpkgs.nixlore.dev>
In-Reply-To: <283964.patch.ce689654cf9b@nixpkgs.nixlore.dev>
References: <283964@nixpkgs.nixlore.dev> <283964.patch.ce689654cf9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283964#discussion_r1468553236
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlmi-auth/package.nix b/pkgs/by-name/tl/tlmi-auth/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-/juXQrb3MsQ6FxmrAa7E1f0vIMu1397tZ1pzLfr56M4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    openssl

`openssl` should be a `buildInputs` to maximize the portability of this package in terms of cross-compilation/static-linking compability etc.
