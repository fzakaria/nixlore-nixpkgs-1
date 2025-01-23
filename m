From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocelot-desktop: init at 1.13.1
Date: Thu, 23 Jan 2025 17:17:34 +0000
Message-ID: <374463.rc1927364543@nixpkgs.nixlore.dev>
In-Reply-To: <374463.rc1926452162@nixpkgs.nixlore.dev>
References: <374463@nixpkgs.nixlore.dev> <374463.rc1926452162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374463#discussion_r1927364543
X-GitHub-Login: griffi-gh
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

how can i check
