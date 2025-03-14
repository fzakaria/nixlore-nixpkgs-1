From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:05:39 +0000
Message-ID: <380691.rc1995646494@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2685663052@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2685663052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995646494
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,238 @@
> [...]
> -# If you see `HTTP Error 429: too many requests` errors while running this
> -# script, refer to:
> -#
> -# https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#updating-plugins-in-nixpkgs-updating-plugins-in-nixpkgs
> -#
> -# (or the equivalent file /doc/languages-frameworks/vim.section.md
> -# from Nixpkgs master tree).
> -#

We probably still want some "run with" examples in this file, maybe also a link to the relevant docs.

Given it has a nix-shell shebang, I'm guessing it'll be something like "run with ./update.py"?
