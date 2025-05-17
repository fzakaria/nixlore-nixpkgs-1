From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Sat, 17 May 2025 15:59:08 +0000
Message-ID: <407500.rc2094155191@nixpkgs.nixlore.dev>
In-Reply-To: <407500.patch.8f42d2676f04@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev> <407500.patch.8f42d2676f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#discussion_r2094155191
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    repo = "upsies";
> +    rev = "v${version}";
> +    hash = "sha256-gjv0HOFV1VdfhVejGbV2+bMxP9BPfB3/3p6nOAYMS34=";
> +  };
> +
> +  pythonRelaxDeps = [
> +    "aiobtclientapi"
> +  ];

Not needed if we package the 1.* version.
