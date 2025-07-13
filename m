From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sun, 13 Jul 2025 16:34:24 +0000
Message-ID: <406725.rc2203459723@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2203459723
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +        ];
> +
> +      });
> +    })
> +  ];
> +
> +  # libxml2 2.14.[0-4] breaks daemon
> +  libxml2' = libxml2.overrideAttrs (oldAttrs: {

Related forthcoming changes: 
- https://github.com/NixOS/nixpkgs/pull/421740
