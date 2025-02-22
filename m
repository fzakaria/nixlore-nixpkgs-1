From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtorrent-rasterbar-1_2_x
Date: Sat, 22 Feb 2025 10:09:38 +0000
Message-ID: <375940.c2676131780@nixpkgs.nixlore.dev>
In-Reply-To: <375940@nixpkgs.nixlore.dev>
References: <375940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375940#issuecomment-2676131780
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our tribler version is almost a year out of date, I'd rather not backport patches at this point.
I'm pinning boost in tribler to version 1.86 to fix this now, and we should really update tribler.
I don't have a lot of time lately, but I'll try to do it once  [Tribler/tribler@9388f4a](https://github.com/Tribler/tribler/commit/9388f4aa0e75c58ef85aa9510fa709b3dd77fe43) is included in a release.
