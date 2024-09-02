From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo-lang: 2.5.4 -> 2.8.0
Date: Mon, 02 Sep 2024 10:21:38 +0000
Message-ID: <338878.rc1740674492@nixpkgs.nixlore.dev>
In-Reply-To: <338878.patch.cbfa64a5777e@nixpkgs.nixlore.dev>
References: <338878@nixpkgs.nixlore.dev> <338878.patch.cbfa64a5777e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338878#discussion_r1740674492
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cairo/default.nix b/pkgs/development/compilers/cairo/default.nix
> @@ -2,20 +2,26 @@
> [...]
> -    hash = "sha256-ctb5VingMczzHLyyEjKgFKNAZI3/fqzjFW/RQGDSsyQ=";
> +    hash = "sha256-zQ+kc4c8YI9vURUEQNqX55mTJBcc2NLp4K8kab3ZjEs=";
>    };
>  
> -  cargoHash = "sha256-T21GuGQaX/VD907MEGp68bQPXrRK0it4o1nLEdHwTsE=";
> +  cargoHash = "sha256-3ah6cHyCppkLJ2e73aGhVemyMRBl9R5a6ufWHmrJHSk=";
> +
> +  # openssl crate requires perl during build process

Only if it's building its own OpenSSL, right? Shouldn't we be using OpenSSL from Nixpkgs?
