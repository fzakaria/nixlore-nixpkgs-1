From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Wed, 06 Aug 2025 01:07:40 +0000
Message-ID: <402103.c3157087556@nixpkgs.nixlore.dev>
In-Reply-To: <402103@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#issuecomment-3157087556
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is really weird, because in the build logs of libva it says
```
Run-time dependency x11-xcb found: NO (tried pkgconfig and cmake)
Run-time dependency xcb found: NO (tried pkgconfig and cmake)
Run-time dependency xcb-dri3 found: NO (tried pkgconfig and cmake)
```

however libx11 clearly has an `$out/lib/pkg-config/x11-xcb.pc` file
