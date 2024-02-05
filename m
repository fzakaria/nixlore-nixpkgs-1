From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 19:09:55 +0000
Message-ID: <286522.rc1478763938@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478588100@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478588100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478763938
X-GitHub-Login: K900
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

Fixed.
