From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: Init at v5.1.3
Date: Fri, 22 Mar 2024 11:05:41 +0000
Message-ID: <275577.rc1535410766@nixpkgs.nixlore.dev>
In-Reply-To: <275577.r1954527484@nixpkgs.nixlore.dev>
References: <275577@nixpkgs.nixlore.dev> <275577.r1954527484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275577#discussion_r1535410766
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manim-slides/package.nix b/pkgs/by-name/ma/manim-slides/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +let
> +  python = python310;
> +in
> +python.pkgs.buildPythonApplication rec {
> +  pname = "manim-slides";
> +  format = "pyproject";
> +  version = "5.0.0";

up to 5.1.3 as of 24/3/20
