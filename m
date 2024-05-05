From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sun, 05 May 2024 11:31:29 +0000
Message-ID: <262124.rc1590284550@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1539233089@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1539233089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1590284550
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
> @@ -0,0 +1,21 @@
> +{ fetchpatch }:
> +let
> +  name = "darwin-sandbox.patch";
> +  url = "https://github.com/nodejs/gyp-next/pull/216.patch";

>It normally does.

I’m not so sure about this. I couldn’t find any official docs except for https://github.com/isaacs/github/issues/997, and I think I’ve seen some commits (orphaned/unreachable/overwritten by force-push) from old PRs vanish, but I might be mistaken.
