From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tokenizers: 0.20.2 -> 0.20.3
Date: Tue, 05 Nov 2024 22:06:23 +0000
Message-ID: <353874.rc1830062678@nixpkgs.nixlore.dev>
In-Reply-To: <353874.rc1830020897@nixpkgs.nixlore.dev>
References: <353874@nixpkgs.nixlore.dev> <353874.rc1830020897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353874#discussion_r1830062678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -74,14 +74,14 @@ let
> [...]
>      owner = "huggingface";
>      repo = "tokenizers";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-6uUlDLL1dMg5/6/z8AuB7ibqSJ7IUVexHDTkLx35wFY=";
> +    hash = "sha256-NPH++kPPaSPR3jm6mfh+4aep6stj0I4bA24kFtaJSKU=";
>    };
>  
>    cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };

I am not sure we can use `cargoHash` when using `buildPythonPackage` + `maturin` but I could be wrong on that.
