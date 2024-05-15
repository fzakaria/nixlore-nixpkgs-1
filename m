From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for native FreeBSD
Date: Wed, 15 May 2024 08:30:34 +0000
Message-ID: <311779.r2057273510@nixpkgs.nixlore.dev>
In-Reply-To: <311779@nixpkgs.nixlore.dev>
References: <311779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311779#pullrequestreview-2057273510
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only part of this which is not documented inline is that ldd is not part of the freebsd stdenv, so it must be added as a propagated build input since meson will invoke ldd by PATH during future builds.

It will?  Can you point to where it does that?  (I grepped Meson for ldd and didn't see anything.)
