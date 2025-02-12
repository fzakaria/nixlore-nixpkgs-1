From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 12 Feb 2025 18:32:14 +0000
Message-ID: <380691.rc1953204310@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1949010200@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1949010200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1953204310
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

Ran `redirects remove-and-redirect vim-out-of-tree-overlays vim`, I hope this is enough
