From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nct6687d: 0-unstable-2024-09-02 -> 0-unstable-2024-11-05
Date: Thu, 05 Dec 2024 13:42:59 +0000
Message-ID: <361739.c2520364696@nixpkgs.nixlore.dev>
In-Reply-To: <361739@nixpkgs.nixlore.dev>
References: <361739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361739#issuecomment-2520364696
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kernel module for zen compiles fine, but for lqx isn't, does `lqx` mess around with `SCHED_CLASS_EXT` implementation?
> 
> CC @thiagokokada @@JerrySM64

It is very likely, lqx does very heavy patching to the kernel (while they share the same sources, zen doesn't enable most of the bigger patches so it is much closer to vanilla).
