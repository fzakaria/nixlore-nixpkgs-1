From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage.lib, sage.test: clang-19 / darwin fixes
Date: Sat, 04 Jan 2025 11:37:01 +0000
Message-ID: <370822.c2571262378@nixpkgs.nixlore.dev>
In-Reply-To: <370822@nixpkgs.nixlore.dev>
References: <370822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370822#issuecomment-2571262378
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, this is really great! Assuming running `r("1+1")` in Sage during normal execution doesn't show any locale warnings in Darwin, this is ready to merge.

from an older sage using lcalc namespace
```
sage: r("1+1")
[1] 2
```

> By the way, one tangentially-related question since you have the hardware to test it (obviously this won't block this PR): We currently have a patch disabling some Singular doctests on Clang due to stack overflows (`patches/disable-singular-doctest.patch`, imported in `sage-src.nix`). Do you know if this patch is still needed?

building now. unfortunately removing the patch requires a sagelib rebuild.
