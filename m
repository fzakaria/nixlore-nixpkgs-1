From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-updates fixes: hevm
Date: Fri, 12 Apr 2024 17:03:48 +0000
Message-ID: <303658.c2052141009@nixpkgs.nixlore.dev>
In-Reply-To: <303658@nixpkgs.nixlore.dev>
References: <303658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303658#issuecomment-2052141009
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you follow the examples in configuration-common.nix and fetch this patch from GitHub with `fetchpatch`?
> 
> Oh, at the moment, there is no such patch as permanent link from github available. I think I found other examples who store patch under `pkgs/development/haskell-modules/patches/`. What's the guideline here?

I haven’t heard about a patch link which can’t be made into a permanent one. What’s the issue, do you need a commit range? GitHub can do that.

The guideline is: Avoid if sensibly possible.
