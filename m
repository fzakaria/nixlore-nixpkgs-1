From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 12:08:37 +0000
Message-ID: <379702.c2661401776@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#issuecomment-2661401776
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Version 143](https://ares-emu.net/news/ares-v143-released) was just released today. Looks like that release fixes a pretty notable regression so I don't know how to go forward with this package.

Should we leave it as is and get it merged and I can send a separate PR for the v143 update, or should I do it here?

v143 drops the bundled slang-shaders so I will need to either submit it as a new package or build it separately in this derivation again.
