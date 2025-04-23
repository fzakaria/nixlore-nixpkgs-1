From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Wed, 23 Apr 2025 19:26:27 +0000
Message-ID: <400594.rc2056753028@nixpkgs.nixlore.dev>
In-Reply-To: <400594.rc2056672707@nixpkgs.nixlore.dev>
References: <400594@nixpkgs.nixlore.dev> <400594.rc2056672707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400594#discussion_r2056753028
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ros2-rust";
> +    repo = "cargo-ament-build";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-5D0eB3GCQLgVYuYkHMTkboruiYSAaWy3qZjF/hVpRP0=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;

You do realise that [I](https://github.com/ros2-rust/cargo-ament-build/pull/23) and the [main maintainer](https://github.com/ros2-rust/cargo-ament-build/pull/20) of this [repository](https://github.com/ros2-rust/cargo-ament-build/) have made corresponding pull requests?
