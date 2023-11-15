From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-tool: init at unstable-2023-11-14
Date: Wed, 15 Nov 2023 03:46:36 +0000
Message-ID: <267578.rc1393600762@nixpkgs.nixlore.dev>
In-Reply-To: <267578.rc1393589099@nixpkgs.nixlore.dev>
References: <267578@nixpkgs.nixlore.dev> <267578.rc1393589099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267578#discussion_r1393600762
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "FrameworkComputer";
> +    repo = "framework-system";
> +    rev = "491a587342a5d79366a25d803b7065169314279c";
> +    hash = "sha256-qDtW4DvY19enCfkOBRaako9ngAkmSreoNWlL4QE2FAk=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

Fixed, thanks!
