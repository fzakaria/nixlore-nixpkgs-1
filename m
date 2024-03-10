From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.4.0 -> 1.5.0
Date: Sun, 10 Mar 2024 02:50:44 +0000
Message-ID: <291734.rc1518709235@nixpkgs.nixlore.dev>
In-Reply-To: <291734.rc1503682205@nixpkgs.nixlore.dev>
References: <291734@nixpkgs.nixlore.dev> <291734.rc1503682205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291734#discussion_r1518709235
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -55,6 +56,10 @@ buildPythonApplication rec {
>      versioneer
>      bc
>      zip
> +    # OpenSCAD is an optional dependency (see
> +    # https://github.com/yaqwsx/KiKit/blob/v1.5.0/docs/installation/intro.md#optional-dependencies),
> +    # but is needed to run unit tests.
> +    openscad

i think i'm gonna open a copy of this PR with the optional dependency in `propagatedBuildInputs` in a day or two if nothing's happened here by then...
