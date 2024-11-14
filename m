From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Thu, 14 Nov 2024 19:49:04 +0000
Message-ID: <347776.rc1842806731@nixpkgs.nixlore.dev>
In-Reply-To: <347776.rc1842800832@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.rc1842800832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1842806731
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,99 @@
> [...]
> +          ];
> +        });
> +      override = f: makeCustomizable (freecad.override f);
> +      overrideAttrs = f: makeCustomizable (freecad.overrideAttrs f);
> +    };
> +in
> +{
> +  inherit makeCustomizable;

Suggested by @AndersonTorres and @Pandapip1 [here](https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1811579036)
