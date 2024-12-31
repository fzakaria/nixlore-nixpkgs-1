From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi-pack: init at 0.3.1
Date: Tue, 31 Dec 2024 02:51:28 +0000
Message-ID: <369397.rc1899889772@nixpkgs.nixlore.dev>
In-Reply-To: <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev> <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397#discussion_r1899889772
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-gzP/01pck14cMN0PopoCO27dxncWz4yIZFAzXU+4IQ0=";
> +  };
> +  cargoHash = "sha256-2kr4mFqG8IuRR3XiiGFlEX70c4NIcdF0NICwyrdjhcs=";
> +
> +  # As the version is updated, the number of failed tests continues to grow.
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };

Put this right before meta
