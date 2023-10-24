From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhsenv-bubblewrap includes /usr/lib and /usr/lib32 in LD_LIBRARY_PATH
Date: Tue, 24 Oct 2023 16:51:03 +0000
Message-ID: <262775.c1777641716@nixpkgs.nixlore.dev>
In-Reply-To: <262775@nixpkgs.nixlore.dev>
References: <262775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262775#issuecomment-1777641716
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LD_LIBRARY_PATH` problematic because it has priority over `RUNPATH` inside ELF. I don't think they are any useful because in FHS env `/etc/ld.so.conf` already contains all these paths.
