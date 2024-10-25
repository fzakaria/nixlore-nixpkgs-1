From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql_17: init at 17.0
Date: Fri, 25 Oct 2024 20:29:19 +0000
Message-ID: <351253.c2438737973@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253#issuecomment-2438737973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 32 packages failed to build:
> ...
> postgresql12JitPackages.plr
> postgresql12Packages.plr
> postgresql13JitPackages.plr
> postgresql13Packages.plr
> postgresql14JitPackages.plr
> postgresql14Packages.plr
> postgresql15JitPackages.plr
> postgresql15Packages.plr
> postgresql16JitPackages.plr
> postgresql16Packages.plr
> postgresql17JitPackages.plr
> postgresql17Packages.plr

Hm, those build fine for me. Can you see what the error is for you, @kirillrdy?

> postgresql12JitPackages.lantern
> postgresql13JitPackages.lantern
> postgresql14JitPackages.lantern
> postgresql15JitPackages.lantern
> postgresql16JitPackages.lantern

Those fail on master, too. Haven't looked into that, yet, but shouldn't be critical for this PR.

The remaining failures are for PG17. Hopefully those will be resolved over time when more extension updates are available.
