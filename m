From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Wed, 18 Jun 2025 11:13:16 +0000
Message-ID: <417804.rc2154333090@nixpkgs.nixlore.dev>
In-Reply-To: <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2154333090
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -19,7 +19,7 @@
>  - `gentium` package now provides `Gentium-*.ttf` files, and not `GentiumPlus-*.ttf` files like before. The font identifiers `Gentium Plus*` are available in the `gentium-plus` package, and if you want to use the more recently updated package `gentium` [by sil](https://software.sil.org/gentium/), you should update your configuration files to use the `Gentium` font identifier.
>  - `space-orbit` package has been removed due to lack of upstream maintenance. Debian upstream stopped tracking it in 2011.
>  - `command-not-found` package is now disabled by default; it works only for nix-channels based systems, and requires setup for it to work.
> -
> +- `kbd` package's `outputs` now include a `bin` and `man` outputs. In particular, the `unicode_start` and `unicode_stop` Bash scripts are now not installed by default, making pulling `bash` optional.

When I first read the sentence, I didn't really understand correctly. When I check the diff in the nix file, I notice that now `bash` is included by default.

Perhaps rephrasing it in that sense would be easier to grasp?
