From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Sun, 30 Mar 2025 13:54:45 +0000
Message-ID: <391331.c2764574207@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#issuecomment-2764574207
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I won't be against this issue being solved in `stdenv` for all the packages at once, but it is currently an issue here, so, IHMO, a proper way to proceed is to merge this, and then remove those `ulimit` lines from everywhere when `stdenv` is fixed.

Also, nix daemon is very inconvenient to use with SLNOSy remote-build infra and that infra in very convenient otherwise, so, it won't be fixed that way for me at the very least.
