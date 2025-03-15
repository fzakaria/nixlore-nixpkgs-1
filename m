From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sat, 15 Mar 2025 21:22:39 +0000
Message-ID: <389779.rc1997333133@nixpkgs.nixlore.dev>
In-Reply-To: <389779.rc1997315955@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.rc1997315955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1997333133
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +  pytest-xdist,
> +  pytestCheckHook,
> +  versionCheckHook,
> +}:
> +
> +let
> +  # This is a list of all LaTeX packages used by manimgl according to manimlib/tex_templates.yml
> +  manim-tinytex = texliveInfraOnly.withPackages (

No idea. This was how the community version of [manim](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/manim/default.nix#L273) is maintained in nixpkgs. I tried extracting the packages from the `tex_template.yml` from the source code, but the packages don't have the same name in nixpkgs and its a pain to find the corresponding package in nixpkgs.
