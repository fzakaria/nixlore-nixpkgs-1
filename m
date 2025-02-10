From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 10 Feb 2025 12:57:18 +0000
Message-ID: <380691.rc1949010200@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.675470ee833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1949010200
X-GitHub-Login: fricklerhandwerk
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

Please don't just delete entries. Instead redirect old identifiers to some new or replacement item or to a release note in the Nixpkgs manual that explains why the entry is gone.
