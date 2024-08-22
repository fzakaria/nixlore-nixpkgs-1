From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Thu, 22 Aug 2024 09:32:50 +0000
Message-ID: <336137.rc1726705093@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1724832630@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1724832630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1726705093
X-GitHub-Login: PerchunPak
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

I ran `ruff format` which is [99.9%](https://docs.astral.sh/ruff/faq/#how-does-ruffs-formatter-compare-to-black) compatible with black (just because it was installed on my system), so whatever?
