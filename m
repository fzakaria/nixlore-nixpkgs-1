From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mini-treewide: use melpabuild in some Elisp packages
Date: Sun, 21 Jul 2024 04:06:15 +0000
Message-ID: <325168.rc1685632997@nixpkgs.nixlore.dev>
In-Reply-To: <325168.rc1681118483@nixpkgs.nixlore.dev>
References: <325168@nixpkgs.nixlore.dev> <325168.rc1681118483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325168#discussion_r1685632997
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
> @@ -1,55 +1,34 @@
> [...]
> +  popon,
> +  unstableGitUpdater,
>  }:
>  
> -let
> -  rev = "1851d8fa2a27d3fd8deeeb29cd21c3002b8351ba";
> -in
>  melpaBuild {

Well, yes, but I do not think this is needed.
In my opinion, the change is small enough to be understandable.

If you prefer, I can do this.
