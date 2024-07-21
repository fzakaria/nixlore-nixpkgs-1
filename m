From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mini-treewide: use melpabuild in some Elisp packages
Date: Sun, 21 Jul 2024 12:44:35 +0000
Message-ID: <325168.rc1685731530@nixpkgs.nixlore.dev>
In-Reply-To: <325168.rc1681118483@nixpkgs.nixlore.dev>
References: <325168@nixpkgs.nixlore.dev> <325168.rc1681118483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325168#discussion_r1685731530
X-GitHub-Login: kira-bruneau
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

I was just thinking that if this PR was going to be blocked by something unrelated it would be easier to merge it in smaller chunks, but this looks good to me, so I'd say don't bother!
