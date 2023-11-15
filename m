From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratom: 0.6.14 -> 0.6.16
Date: Wed, 15 Nov 2023 00:29:12 +0000
Message-ID: <263860.c1811608517@nixpkgs.nixlore.dev>
In-Reply-To: <263860@nixpkgs.nixlore.dev>
References: <263860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263860#issuecomment-1811608517
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run-time dependency serd-0 found: YES 0.30.16
Dependency sord-0 found: NO found 0.16.14 but need: '>= 0.16.16'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency sord-0 found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency sord-0
meson.build:45:11: ERROR: Neither a subproject directory nor a sord.wrap file was found.
A full log can be found at /build/sratom-0.6.16/build/meson-logs/meson-log.txt
