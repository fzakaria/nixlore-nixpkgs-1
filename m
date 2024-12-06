From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.windows.mingw_w64_pthreads
Date: Fri, 06 Dec 2024 20:23:53 +0000
Message-ID: <362550.c2524091598@nixpkgs.nixlore.dev>
In-Reply-To: <362550@nixpkgs.nixlore.dev>
References: <362550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362550#issuecomment-2524091598
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 - that's the commit where you bumped mingw-w64 from 11 to 12 in addition to adding the Aarch64 Windows targets. The code looks like it *should* still work with msvcrt, unless this truly is an upstream bug. Maybe there's another dependency that we need to have when we're targeting msvcrt?
