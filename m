From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with `matplotlib` and `jupyter` causes run-time Qt version conflicts in LXQt desktop environment
Date: Thu, 01 Aug 2024 22:42:14 +0000
Message-ID: <299385.c2264140826@nixpkgs.nixlore.dev>
In-Reply-To: <299385@nixpkgs.nixlore.dev>
References: <299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299385#issuecomment-2264140826
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @phiadaarr Do you really need python3Packages.jupyter? python3Packages.notebook should cover most of use cases.

Thanks for this (potential) workaround (I have not tried it yet). I believe in any way, the behaviour that I describe above is a bug. 

> The issue in the original post I experience myself. And moreover, there seems to be a requirement to have the same version of wayland stuff in flake as in the host system. And none of this is matplotlib-specific, I suspect.

I am on X11. So it appears to be independent of X11 vs wayland.
