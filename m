From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sun, 20 Oct 2024 11:49:38 +0000
Message-ID: <349841.rc1807793547@nixpkgs.nixlore.dev>
In-Reply-To: <349841.patch.d6cd2901a282@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev> <349841.patch.d6cd2901a282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#discussion_r1807793547
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/detect-it-easy/package.nix b/pkgs/by-name/de/detect-it-easy/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      name = "detect-it-easy";
> +      desktopName = "Detect It Easy";
> +      exec = "die";
> +      icon = "die";
> +      comment = finalAttrs.meta.description;
> +      categories = [ "Development" ];
> +    })
> +  ];

Do we need it with the `install.sh` workaround?
