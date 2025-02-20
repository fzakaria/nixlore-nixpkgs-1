From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coiled: init at 1.79.2
Date: Thu, 20 Feb 2025 13:40:24 +0000
Message-ID: <383626.rc1963586186@nixpkgs.nixlore.dev>
In-Reply-To: <383626.rc1963425925@nixpkgs.nixlore.dev>
References: <383626@nixpkgs.nixlore.dev> <383626.rc1963425925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383626#discussion_r1963586186
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    jsondiff
> +    paramiko
> +    pip-requirements-parser
> +    prometheus-client
> +    rich
> +    toml
> +    typing-extensions
> +    wheel

I assume yes, as that is a dependency requirement in coiled's [conda feedstock](https://github.com/conda-forge/coiled-feedstock/blob/182c5c967801f56e8c70b63d56706b1df07c9122/recipe/meta.yaml#L51)
