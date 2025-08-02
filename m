From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Sat, 02 Aug 2025 10:50:46 +0000
Message-ID: <416425.rc2249207912@nixpkgs.nixlore.dev>
In-Reply-To: <416425.patch.9f9bd4f36f5c@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.patch.9f9bd4f36f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2249207912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -18,6 +18,7 @@
>  - `base16-builder` node package has been removed due to lack of upstream maintenance.
>  - `gentium` package now provides `Gentium-*.ttf` files, and not `GentiumPlus-*.ttf` files like before. The font identifiers `Gentium Plus*` are available in the `gentium-plus` package, and if you want to use the more recently updated package `gentium` [by sil](https://software.sil.org/gentium/), you should update your configuration files to use the `Gentium` font identifier.
>  - `space-orbit` package has been removed due to lack of upstream maintenance. Debian upstream stopped tracking it in 2011.
> +- `command-not-found` package is now disabled by default; it works only for nix-channels based systems, and requires setup for it to work.

This should have go into the NixOS release notes `nixos/doc/manual/release-notes`, not the nixpkgs ones. Can you make a follow up change?
