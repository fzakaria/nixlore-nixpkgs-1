From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.rccl: build with MSCCL++
Date: Fri, 11 Dec 2026 13:39:36 +0000
Message-ID: <600067.rc4888463344@nixpkgs.nixlore.dev>
In-Reply-To: <600067.patch.9d1478d76cb0@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev> <600067.patch.9d1478d76cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067#discussion_r4888463344
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211133936.Nid1Lib9w4UL57tX5EGVYRieT4UUgBBSGAJ1N6mKCzo@z>

> diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
> @@ -9,7 +9,8 @@
>    rocm-core,
>    pkg-config,
>    clr,
> -  mscclpp,

Add a warn to the base package for removal? It's `0.5.2-unstable-2024-12-13` and only consumed here. I didn't attempt to bring it along for /10.
