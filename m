From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Fri, 12 Apr 2024 09:50:00 +0000
Message-ID: <302050.c2051433360@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2051433360
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said the rationale for disabling the tests on risc apply to armv6l imo.

There's an important difference.  For RISC-V, we expect that over time fewer people will be building using emulators as hardware gets more powerful, so disabling the tests to accommodate the emulator is a temporary hack.  For armv6l, I don't think that's the case, so it wouldn't be something we could get rid of later.
