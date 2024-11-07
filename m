From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.pkgsStatic.stdenv
Date: Thu, 07 Nov 2024 11:38:59 +0000
Message-ID: <281596.c2462015423@nixpkgs.nixlore.dev>
In-Reply-To: <281596@nixpkgs.nixlore.dev>
References: <281596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281596#issuecomment-2462015423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the later does yield `x86_64-w64-mingw32`

It does - but it's not static anymore. `pkgsCross` resets *everything* , so the pkgsStatic information is lost.

Semantically it would mean something else than the first line. The second line would be: "Use a statically compiled build system to cross-compile to dynamically linked mingw".
