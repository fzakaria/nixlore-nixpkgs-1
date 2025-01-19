From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylette: init at 4.0.0
Date: Sun, 19 Jan 2025 11:46:28 +0000
Message-ID: <373544.rc1921535229@nixpkgs.nixlore.dev>
In-Reply-To: <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
References: <373544@nixpkgs.nixlore.dev> <373544.patch.8afffefda814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373544#discussion_r1921535229
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        inherit version;
> +        pname = "pillow";
> +        hash = "sha256-Fmwc1NJDCbMNYfefSpEUt7IxPXRQkSJ3hV/139fNSgY=";
> +      };
> +    }))
> +    requests
> +    typer
> +    numpy_1

We can't accept the propagation of a versioned package since it causes a PYTHONPATH conflict.

see more information, https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
