From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Sun, 26 May 2024 21:30:30 +0000
Message-ID: <313982.c2132401930@nixpkgs.nixlore.dev>
In-Reply-To: <313982@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2132401930
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, this github bug is basically a rite of passage and you got off easy with only a few pings :D

The only fix I can think of for the /usr/bin/env reliance is patching the tests to refer to `${coreutils}/bin/env`, since we can't really control the contents of the sandbox purely.

Darwin build is timing out due to an LLVM build, I'll throw it at my mac.
