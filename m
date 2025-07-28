From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 28 Jul 2025 15:16:50 +0000
Message-ID: <406725.rc2236911469@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2203459723@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2203459723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2236911469
X-GitHub-Login: different-error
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

That PR merged into staging. It looks like staging gets merged into master every couple of weeks. I intend to use the libxml2_13 package once that completes. Thanks!
