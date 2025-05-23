From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: fishPlugins.fzf-fish
Date: Fri, 23 May 2025 13:07:50 +0000
Message-ID: <410069.c2904366584@nixpkgs.nixlore.dev>
In-Reply-To: <410069@nixpkgs.nixlore.dev>
References: <410069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410069#issuecomment-2904366584
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not an r13y issue, but a build failure - please use the correct issue template next time.

I thought that a `0.kind: build failure` issue is reserved only for the packages which fail in hydra. I will try to use this next time.

> We can either wrap the final script or just modify all occurrences of fishtape.

I tried to do this in https://github.com/NixOS/nixpkgs/pull/410155 but I guess just sourcing the missing fish function was not enough (at least on my environment).
