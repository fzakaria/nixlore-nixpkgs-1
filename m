From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: pin Boost 1.86 and fix Makefile
Date: Thu, 23 Jan 2025 23:28:35 +0000
Message-ID: <376230.c2611220846@nixpkgs.nixlore.dev>
In-Reply-To: <376230@nixpkgs.nixlore.dev>
References: <376230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376230#issuecomment-2611220846
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fixes. Builds for me on x64 Linux.

Unfortunately cross-compiling seems to be broken, most likely for a while already. (Log: https://paste.fliegendewurst.eu/YS2r3c.log)
Please add `meta.broken = stdenv.buildPlatform != stdenv.hostPlatform`, with a comment containing the error from the log.
Maybe I'll try to fix it sometime, but it doesn't look easily fixable.
