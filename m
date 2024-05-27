From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Mon, 27 May 2024 22:13:07 +0000
Message-ID: <311198.rc1616412370@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.92fd43bd759a@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.92fd43bd759a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1616412370
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,26 +1,27 @@
> [...]
> -, ghostscript
> +  enableOSM ? true,
> +  osm-gps-map,
> +  glib-networking,
> +  enableGraphviz ? true,
> +  graphviz,
> +  enableGhostscript ? true,
> +  ghostscript,

Why the change to the formatting?

If you really want to use this formatting, use `nixfmt-rfc-style` on the entire file, but I think this is unnecessary for this PR.

This suggestion also applies to all other files that had formatting changes.
