From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 21:46:15 +0000
Message-ID: <395287.rc2023719977@nixpkgs.nixlore.dev>
In-Reply-To: <395287.rc2023668932@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev> <395287.rc2023668932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#discussion_r2023719977
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "aviramha";
> +    repo = "ormsgpack";
> +    rev = version;
> +    hash = "sha256-lFKHXTYtYEjtu+nXemQnB0yjkFD69gr0n7XfJ1Hy3J0=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;

Thank you. That's what I get for using nix-init. :(

Fixed.
