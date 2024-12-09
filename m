From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] venera: init at 1.0.8
Date: Mon, 09 Dec 2024 12:37:17 +0000
Message-ID: <359919.rc1875915255@nixpkgs.nixlore.dev>
In-Reply-To: <359919.patch.df96e51f3cd1@nixpkgs.nixlore.dev>
References: <359919@nixpkgs.nixlore.dev> <359919.patch.df96e51f3cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359919#discussion_r1875915255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        "comic"
> +        "images"
> +      ];
> +    })
> +  ];
> +
> +  extraWrapProgramArgs = ''
> +    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"

We should not use pname here
