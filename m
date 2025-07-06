From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: enable ifc unconditionally
Date: Sun, 06 Jul 2025 08:45:18 +0000
Message-ID: <422675.rc2188119050@nixpkgs.nixlore.dev>
In-Reply-To: <422675.rc2187267099@nixpkgs.nixlore.dev>
References: <422675@nixpkgs.nixlore.dev> <422675.rc2187267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422675#discussion_r2188119050
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -35,27 +34,23 @@
> [...]
> +    pybind11
> +    pycollada
> +    pyside6
> +    python
> +    pyyaml # (at least for) PyrateWorkbench
> +    scipy
> +    shiboken6
> +    ifcopenshell

Seriously? Not even whitespace changes, literally just orderin? Make a documentation suggestion if you actually care about these things, don't nit on random trivial PRs!

Anyways, fixed...
