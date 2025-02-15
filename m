From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 18:26:51 +0000
Message-ID: <379702.c2661036292@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#issuecomment-2661036292
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you perhaps have no X server available? (e.g. no XWayland, `DISPLAY` unset, or something along those lines.) I know hiro does not handle this case gracefully.

That is indeed the case.

Looking at the source code, I see that it is unlikely to work on Wayland, even though I would expect more graceful handling of this case. But that is an upstream issue and not something requiring a fix in nixpkgs.
