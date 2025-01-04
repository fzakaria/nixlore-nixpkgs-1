From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage.lib, sage.test: clang-19 / darwin fixes
Date: Sat, 04 Jan 2025 13:26:41 +0000
Message-ID: <370822.c2571297974@nixpkgs.nixlore.dev>
In-Reply-To: <370822@nixpkgs.nixlore.dev>
References: <370822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370822#issuecomment-2571297974
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, one tangentially-related question since you have the hardware to test it (obviously this won't block this PR): We currently have a patch disabling some Singular doctests on Clang due to stack overflows (`patches/disable-singular-doctest.patch`, imported in `sage-src.nix`). Do you know if this patch is still needed?

the patch is still needed, unfortunately
