From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-cli: init at 8.0.0
Date: Fri, 17 May 2024 17:47:15 +0000
Message-ID: <312429.rc1605369061@nixpkgs.nixlore.dev>
In-Reply-To: <312429.rc1605362371@nixpkgs.nixlore.dev>
References: <312429@nixpkgs.nixlore.dev> <312429.rc1605362371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312429#discussion_r1605369061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccinifier-cli/package.nix b/pkgs/by-name/ca/catppuccinifier-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    hash = "sha256-CEjdCr7QgyQw+1VmeEyt95R0HKE0lAKZHrwahaxgJoU=";
> +  };
> +
> +  sourceRoot = "${src.name}/src/catppuccinifier-cli";
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Isn't it upstream lock? It's just we can't use git crate with that
