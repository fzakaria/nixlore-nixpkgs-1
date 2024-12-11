From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 11 Dec 2024 21:36:04 +0000
Message-ID: <356873.rc1881035157@nixpkgs.nixlore.dev>
In-Reply-To: <356873.rc1851041323@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.rc1851041323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1881035157
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +    inherit version pname src;
> +
> +    # `hyper-tls` and `rustls-pemfile` aren't in the upstream lockfile, but are in
> +    # Tauri's. This lock file is the upstream one with both of those added.
> +    # `hper-tls` and `rustls-pemfile` are optional dependencies of `reqwest`.
> +    cargoLock = {
> +      lockFile = ./Cargo.lock;
> +    };

Using the merged commit as a patch for now.
