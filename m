From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 10 Feb 2025 17:37:53 +0000
Message-ID: <380691.rc1949600749@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1949010200@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1949010200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1949600749
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3833,9 +3833,6 @@
>    "updating-plugins-in-nixpkgs": [
>      "index.html#updating-plugins-in-nixpkgs"
>    ],
> -  "vim-out-of-tree-overlays": [
> -    "index.html#vim-out-of-tree-overlays"

> Those redirects helper commands in the docs shell environment are supposed to do that source manipulation for you, and clearly need more work.

Yeah, I get `command not found` on them
