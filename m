From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Thu, 05 Sep 2024 04:56:53 +0000
Message-ID: <337961.rc1744801999@nixpkgs.nixlore.dev>
In-Reply-To: <337961.rc1744246678@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev> <337961.rc1744246678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#discussion_r1744801999
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -624,7 +633,7 @@ in
>  
>        shell = cc.shell;
>  
> -      inherit (prevStage.stdenv) fetchurlBoot;
> +      inherit fetchurlBoot;

No reason in particular, it was easier to remove all fetchurl/fetchurlBoot instances in stdenv/linux and rewrite it from scratch to when working on this PR, and I haven’t minimized the diff yet because some commits should be split into separate PRs (e.g. openssl stuff).
