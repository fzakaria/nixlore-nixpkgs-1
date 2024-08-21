From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 10:37:07 +0000
Message-ID: <336137.rc1724832630@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724832630
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -328,12 +328,11 @@ def load_plugins_from_csv(
> [...]
> -
>  def run_nix_expr(expr, nixpkgs: str, **args):
> -    '''
> +    """
>      :param expr nix expression to fetch current plugins
>      :param nixpkgs Path towards a nixpkgs checkout
> -    '''
> +    """

aws this changed by the black formatter ?
