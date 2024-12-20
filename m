From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Fri, 20 Dec 2024 06:00:02 +0000
Message-ID: <357313.rc1893508859@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1889344160@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1889344160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1893508859
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "outlines_core";
> +    hash = "sha256-CSWhKrHogYxvGJb+79tNTYySLmRhUVBi0b0+YEWbAoE=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;

I discussed with upstream, they will make one in future versions.
