From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: cleanup, enable checks on darwin
Date: Fri, 11 Oct 2024 21:24:09 +0000
Message-ID: <347763.rc1797434794@nixpkgs.nixlore.dev>
In-Reply-To: <347763.rc1795735585@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev> <347763.rc1795735585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763#discussion_r1797434794
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -66,7 +65,7 @@ buildPythonPackage rec {
>      ipython
>      ipywidgets
>      which
> -    orca
> +    # orca # unable to locate binary, is this the right package?

seem to have glossed over that one. while not a proper `[extras]` group, it is nice to document
