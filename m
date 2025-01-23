From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocelot-desktop: init at 1.13.1
Date: Thu, 23 Jan 2025 06:47:47 +0000
Message-ID: <374463.rc1926452162@nixpkgs.nixlore.dev>
In-Reply-To: <374463.patch.c3fd0b941ff9@nixpkgs.nixlore.dev>
References: <374463@nixpkgs.nixlore.dev> <374463.patch.c3fd0b941ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374463#discussion_r1926452162
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocelot-desktop/package.nix b/pkgs/by-name/oc/ocelot-desktop/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +      ];
> +      mimeTypes = [
> +        "inode/directory"
> +      ];
> +    })
> +  ];
> +
> +  # passthru.updateScript = gitUpdater { rev-prefix = "v"; };

Any reason why this is commented ?
