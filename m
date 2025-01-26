From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Sun, 26 Jan 2025 21:44:04 +0000
Message-ID: <377105.rc1929878450@nixpkgs.nixlore.dev>
In-Reply-To: <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev> <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#discussion_r1929878450
X-GitHub-Login: FliegendeWurst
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

```suggestion
```
We have stem 1.8.3 in nixpkgs which should be compatible
