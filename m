From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 17:26:40 +0000
Message-ID: <379702.c2661014306@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#issuecomment-2661014306
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you perhaps have no X server available? (e.g. no XWayland, `DISPLAY` unset, or something along those lines.) I know hiro does not handle this case gracefully.

I just re-built and it is still working for me.
