From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edcas-client: init at 0.2.6
Date: Sat, 13 Jan 2024 00:38:18 +0000
Message-ID: <280601.rc1451054543@nixpkgs.nixlore.dev>
In-Reply-To: <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
References: <280601@nixpkgs.nixlore.dev> <280601.patch.1eb69c32348f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280601#discussion_r1451054543
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edcas-client/package.nix b/pkgs/by-name/ed/edcas-client/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-1IkaulUeTdAbLSaVmINaAMrfAK5SSGFpW2l04PPZylA=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };

Was reading the docs on this, isn't this only done when building a non-Rust package including Rust code?
Ref: https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo
