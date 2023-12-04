From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Mon, 04 Dec 2023 21:24:28 +0000
Message-ID: <271476.c1839501724@nixpkgs.nixlore.dev>
In-Reply-To: <271476@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#issuecomment-1839501724
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one packages fails to build. is this expected?
> 
> Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 
>     * himitsu-firefox
> 
> 
> 1 package failed to build:
> 
>     * hareThirdParty.hare-json
> 
> 
> 4 packages built:
> 
>     * hare
> 
>     * hare.man
> 
>     * harec
> 
>     * himitsu
> 
> 
> other than that LGTM. a few nits described inline.

This is to be expected: I've had the same problem when packaging [`hare-toml`](https://github.com/NixOS/nixpkgs/pull/271761/files).

~I'm going to create a patch upstream and a PR to update `hare-json` to this version of `Hare`.~

Actually, upstream seems to have already fix it: see [here](https://git.sr.ht/~sircmpwn/hare-json/commit/8632e5c80dc14dd8ec4fb096cec3fc38702024d9).

Created the [`hare-json` PR](https://github.com/NixOS/nixpkgs/pull/272136#issue-2024814067).
