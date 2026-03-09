From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.bash
Date: Mon, 09 Mar 2026 20:31:30 +0000
Message-ID: <333338.c4026718988@nixpkgs.nixlore.dev>
In-Reply-To: <333338@nixpkgs.nixlore.dev>
References: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338#issuecomment-4026718988
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is relating to msys2 bash which is not related to mingw. Mysys2 is the environment of mingw not the other way around. So it makes sense that bash doesn't build on this platform, as I was discussing with @puffnfresh.

Simply things: MSYS2 = Mingw, Mingw != MSYS2.
