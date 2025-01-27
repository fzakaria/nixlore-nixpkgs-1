From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Mon, 27 Jan 2025 08:11:47 +0000
Message-ID: <377105.rc1930117776@nixpkgs.nixlore.dev>
In-Reply-To: <377105.rc1929878450@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev> <377105.rc1929878450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#discussion_r1930117776
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +          };
> +          buildInputs = with pkgs.python312Packages; [ setuptools ];
> +
> +        };
> +
> +      };
> +    }).withPackages
> +      (ps: [ ps.stem ]);

actually it isn't and I get a circular import error when trying to use it, hence why I had to get the previous one from pypi.
