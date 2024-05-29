From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Wed, 29 May 2024 19:10:20 +0000
Message-ID: <311198.rc1619359603@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1616412370@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1616412370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1619359603
X-GitHub-Login: AkechiShiro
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

Thanks will do so, I wasn't aware of the tool name and `nixfmt` currently does not do a good job I believe.
