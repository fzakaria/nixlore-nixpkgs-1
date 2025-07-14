From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: use pyproject = true, use --replace-fail
Date: Mon, 14 Jul 2025 10:45:58 +0000
Message-ID: <424913.rc2204544443@nixpkgs.nixlore.dev>
In-Reply-To: <424913.rc2203525204@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev> <424913.rc2203525204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913#discussion_r2204544443
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -85,6 +85,8 @@ python3.pkgs.buildPythonApplication rec {
>      else
>        null;
>  
> +  build-system = [ python3.pkgs.setuptools ];

>  don't think this needs to be modified.

Why not? Have you tested it's spliced correctly?
