From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Fri, 10 Jan 2025 14:04:50 +0000
Message-ID: <372249.rc1910420696@nixpkgs.nixlore.dev>
In-Reply-To: <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev> <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#discussion_r1910420696
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-imox/aKbW4sUX3zZbegK2BrBnyZ8Sal91NkuTHCcXxQ=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "${src.name}/apps/readest-app";
> +
> +  cargoLock.lockFile = ./Cargo.lock;

Why do you use the lock file instead of the hash?
