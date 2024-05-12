From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parinfer-rust-emacs: init at 0.4.6
Date: Sun, 12 May 2024 12:38:46 +0000
Message-ID: <310468.rc1597629515@nixpkgs.nixlore.dev>
In-Reply-To: <310468.patch.97d44a22029a@nixpkgs.nixlore.dev>
References: <310468@nixpkgs.nixlore.dev> <310468.patch.97d44a22029a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310468#discussion_r1597629515
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parinfer-rust-emacs/package.nix b/pkgs/by-name/pa/parinfer-rust-emacs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-LmfcY9iR7BGh3dF/raSZTIwburtaQRI3I3XvOZG343M=";
> +
> +  nativeBuildInputs = [
> +    llvmPackages.clang
> +    rustPlatform.bindgenHook
> +  ];

Not needed now.

https://github.com/ubolonton/emacs-module-rs/commit/cad972872c61ad2b402a309d2c787b5195e0d503
