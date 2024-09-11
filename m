From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues with `cinny` and `cinny-desktop`
Date: Wed, 11 Sep 2024 01:16:47 +0000
Message-ID: <283756.c2342427612@nixpkgs.nixlore.dev>
In-Reply-To: <283756@nixpkgs.nixlore.dev>
References: <283756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283756#issuecomment-2342427612
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`WEBKIT_DISABLE_COMPOSITING_MODE=1` seems to work for me on x11, but my error is `AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer
`, could you try it along with `GDK_BACKEND="x11"`?

related:
* https://github.com/NixOS/nixpkgs/issues/32580
* https://github.com/NixOS/nixpkgs/issues/205613
