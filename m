From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jemalloc` (`jemallocator`) C toolchain / compilation issues
Date: Mon, 20 Jan 2025 20:53:53 +0000
Message-ID: <370494.c2603215545@nixpkgs.nixlore.dev>
In-Reply-To: <370494@nixpkgs.nixlore.dev>
References: <370494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370494#issuecomment-2603215545
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have been experiencing it with clang, some other user with gcc, but both of us are on NixOS, and problem doesn't repro on other distros as far as we can tell.

BTW, locally I could fix the issue by reverting the default gcc to gcc13.
