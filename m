From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:03:16 +0000
Message-ID: <286522.rc1478588100@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.3a52750ac75d@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.3a52750ac75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478588100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
> @@ -0,0 +1,112 @@
> [...]
> +import json
> +import pathlib
> +from urllib.parse import urlparse
> +
> +import bs4
> +import click
> +import httpx
> +import jinja2

We should have a nix-shell file or shebang to easily execute the scripts.
