From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Tue, 21 Jan 2025 10:20:46 +0000
Message-ID: <374642.c2604299931@nixpkgs.nixlore.dev>
In-Reply-To: <374642@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#issuecomment-2604299931
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does ofborg know what arguments to use and where?

Also, for when building locally and needing arguments, what way is there find out where I can get those arguments from? Example: while cython_0 is taken from python3.pkgs, isPy27 is not also from it and is not easily found because I can't just [search for it](https://search.nixos.org/packages?&query=isPy27). This time I may have got it by trying python2.isPy27, but there might be others that I don't even know what to try on the command line.
