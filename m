From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux kernel updates 2024-08-03
Date: Sat, 03 Aug 2024 19:16:13 +0000
Message-ID: <331938.c2267107897@nixpkgs.nixlore.dev>
In-Reply-To: <331938@nixpkgs.nixlore.dev>
References: <331938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331938#issuecomment-2267107897
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noticed a lot of `cc1: warning: /nix/store/3kck86kxnqggi7610zf0wl7xxj49zs9a-linux-6.10.3.tar.xz: not a directory` spamming the log when building linux_6_10. Anything wrong?
> 
> Edit: also present on all 6.10+ versions.

I suppose it has something to do with https://github.com/torvalds/linux/commit/b1992c3772e69a6fd0e3fc81cd4d2820c8b6eca0 and our `src` envvar.
