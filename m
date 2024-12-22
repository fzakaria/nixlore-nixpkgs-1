From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Sun, 22 Dec 2024 11:11:00 +0000
Message-ID: <348171.c2558418594@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2558418594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it even tries to do it in https://github.com/neutrinolabs/xorgxrdp/blob/devel/xrdpdev/Makefile.am#L8, but LIBDRM_CFLAGS does probably not get propagated for some reason.

The caveat is that the `$(LIBDRM_CFLAGS)` propagation was added in https://github.com/neutrinolabs/xorgxrdp/pull/295. AFAIU it's not in any release yet. You might want to pull it in as well.
