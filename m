From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Wed, 16 Apr 2025 05:43:28 +0000
Message-ID: <398799.rc2046115829@nixpkgs.nixlore.dev>
In-Reply-To: <398799.rc2045259553@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev> <398799.rc2045259553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#discussion_r2046115829
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-ament-build/package.nix b/pkgs/by-name/ca/cargo-ament-build/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-5D0eB3GCQLgVYuYkHMTkboruiYSAaWy3qZjF/hVpRP0=";
> +  };
> +  cargoLock.lockFile = ./Cargo.lock;
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +  nativeBuildInputs = [ pkg-config ];
> +  passthru.updateScript = nix-update-script { };

done
