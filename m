From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: enable ifc unconditionally
Date: Sun, 06 Jul 2025 10:51:14 +0000
Message-ID: <422675.rc2188161333@nixpkgs.nixlore.dev>
In-Reply-To: <422675.rc2187267099@nixpkgs.nixlore.dev>
References: <422675@nixpkgs.nixlore.dev> <422675.rc2187267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422675#discussion_r2188161333
X-GitHub-Login: GaetanLepage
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

Sorry if this comment wasn't clear. I intentionally made a comment (and not a _request for change_) and prefixed my comment with "Nit". Indeed, such comments should not be blocking and you are free to ignore it as you wish.
Maybe I should have made it even more clear. Sorry once again for the misunderstanding.
