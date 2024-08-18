From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: minimal profile: explain building the configurations may be costly
Date: Sun, 18 Aug 2024 16:12:36 +0000
Message-ID: <319122.rc1721010904@nixpkgs.nixlore.dev>
In-Reply-To: <319122.patch.e726d4fa3257@nixpkgs.nixlore.dev>
References: <319122@nixpkgs.nixlore.dev> <319122.patch.e726d4fa3257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319122#discussion_r1721010904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
> @@ -7,3 +7,10 @@ graphical stuff. It's a very short file that enables
> [...]
>  and [disables sound](#opt-sound.enable).
> +
> +With this profile enabled, a lot of package derivations will differ from the
> +ones available for download in the binary cache (because they are built with
> +X libraries enabled by default), and will thus have to be built locally.
> +Hence, while configurations built using this profile may be appropriate for
> +machines with low resources, the configurations themselves should still be
> +built on more powerful machines.

It should be mentioned that this is because of noXlibs which the minimal profile enables.
