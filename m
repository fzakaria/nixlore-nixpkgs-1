From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: freebsd13 -> freebsd
Date: Tue, 30 Apr 2024 16:15:29 +0000
Message-ID: <308032.c2085832346@nixpkgs.nixlore.dev>
In-Reply-To: <308032@nixpkgs.nixlore.dev>
References: <308032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308032#issuecomment-2085832346
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tl;dr FreeBSD provides syscall abi backwards compatibility. We can convert that to forwards compatibility by running our buildbots on the oldest supported (wrt nixpkgs) version of FreeBSD. This can be further converted to forwards compatibility for everyone once the https://github.com/NixOS/nix/pull/9968 is merged, nix can simply be configured to build in a jail claiming to be the lowest supported version.

Thanks for pointing it out! When NixBSD chose to use freebsd (instead of netbsd), and removed the version number from the code (similar to this PR), I once doubted the correctness of what they did.
