From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: use pyproject = true, use --replace-fail
Date: Sun, 13 Jul 2025 21:13:10 +0000
Message-ID: <424913.rc2203525204@nixpkgs.nixlore.dev>
In-Reply-To: <424913.patch.74c2a1c7ca06@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev> <424913.patch.74c2a1c7ca06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913#discussion_r2203525204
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

This won't splice properly, will it?
