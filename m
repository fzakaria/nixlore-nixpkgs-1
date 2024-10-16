From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.lttng-modules: 2.13.13 -> 2.13.15
Date: Wed, 16 Oct 2024 04:20:19 +0000
Message-ID: <348951.c2415698705@nixpkgs.nixlore.dev>
In-Reply-To: <348951@nixpkgs.nixlore.dev>
References: <348951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348951#issuecomment-2415698705
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `linuxKernel.packages.linux_lqx.lttng-modules` is already broken (both at master and current `nixos-unstable` at a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c), so probably no huge concern there. Maybe it should be marked broken, for good measure, but I don't actually know how to do that for just `linux_lqx` off-hand. I'll leave it alone for now since this PR won't make matters any worse.
