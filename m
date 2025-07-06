From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: enable ifc unconditionally
Date: Sun, 06 Jul 2025 11:31:23 +0000
Message-ID: <422675.rc2188198836@nixpkgs.nixlore.dev>
In-Reply-To: <422675.rc2187267099@nixpkgs.nixlore.dev>
References: <422675@nixpkgs.nixlore.dev> <422675.rc2187267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422675#discussion_r2188198836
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

Sure, it was marked nit, and not marked as requested change. Personally i find it weird if all someone reviews is trivial nits and nothing substantial: I am happy to hear nits if i have to touch changes anyways, but if nits are the *only* complaint they quickly feel overly pedantic. But fair enough, you did say nit, lets not get stuck on semantics here. Thanks for taking the time to review this change set, you could have ignored it completely too tbf.
