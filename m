From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: 1.1.1 -> 1.2.0
Date: Fri, 02 May 2025 18:48:22 +0000
Message-ID: <403698.c2847876009@nixpkgs.nixlore.dev>
In-Reply-To: <403698@nixpkgs.nixlore.dev>
References: <403698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403698#issuecomment-2847876009
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > set glibc to 2.17 for linux builds ([efa0b4d](https://github.com/Saghen/blink.cmp/commit/efa0b4d94d2dd1e7b572cd9bd83fbf394d60ec4a)), closes [Saghen/blink.cmp#1482](https://github.com/Saghen/blink.cmp/issues/1482)
> 
> that's not an issue for us, is it?

Looks like it's just allowing an older version to build. We have `2.40` in our stdenv, the previous value was a requirement of `2.21` in that file. Just lowers the minimum version, from what I can tell. The linked issue mentions they are just building on an older OS and can't upgrade the OS to something that has a newer version of `glibc`
