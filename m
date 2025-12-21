From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sun, 21 Dec 2025 10:37:31 +0000
Message-ID: <350065.rc2637737611@nixpkgs.nixlore.dev>
In-Reply-To: <350065.rc2636946002@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.rc2636946002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2637737611
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pnpm.configHook
> +  ];
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 2;
> +    hash = "sha256-dnpU0YDYCaFjZZY2NWYcoVgxA+zlp1Xg0zxsQgYq+Xw=";
> +  };

Note: nativeBuildInputs comes first in the example in the manual.
