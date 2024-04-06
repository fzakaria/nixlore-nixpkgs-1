From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau Gsp loading freezes system
Date: Sat, 06 Apr 2024 12:57:07 +0000
Message-ID: <292860.c2041075146@nixpkgs.nixlore.dev>
In-Reply-To: <292860@nixpkgs.nixlore.dev>
References: <292860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292860#issuecomment-2041075146
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `kernel NULL pointer dereference` message looks like this [NULL pointer when loading nouveau with NvGspRm=1](https://gitlab.freedesktop.org/drm/nouveau/-/issues/343) reported on drm/nouveau. It's reported that kernel 6.8.1 on Ubuntu works without the panic, and I can boot up nouveau with `nouveau.config=NvGspRM=1` on kernel 6.8.3 on NixOS (Plasma 6 Wayland) without the crash, so I think this is resolved.

I just tried it out personally, and the system boots and launched normally. But the system doesn't pick up the nouveau drive which is a different issue so I will be closing this one.
