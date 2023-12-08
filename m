From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable debug info
Date: Fri, 08 Dec 2023 16:38:08 +0000
Message-ID: <272009.c1847499060@nixpkgs.nixlore.dev>
In-Reply-To: <272009@nixpkgs.nixlore.dev>
References: <272009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1847499060
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't say we couldn't, but writing that code takes more time, while the revert is quick.

How long does it take to conservatively write `separateDebugInfo = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64`?  We don't need to be exhaustive at first, but we could stay at near 100% coverage with no more effort than a revert.
