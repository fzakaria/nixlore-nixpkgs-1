From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polyml: enable tests
Date: Mon, 04 Dec 2023 02:55:45 +0000
Message-ID: <264385.c1837759784@nixpkgs.nixlore.dev>
In-Reply-To: <264385@nixpkgs.nixlore.dev>
References: <264385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264385#issuecomment-1837759784
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds `checkTarget = "check";` didn't work (got the same `no Makefile or custom checkPhase, doing nothing` message and no tests were ran), but the other suggestion works fine.

I've updated the PR to incorporate the conflicting hash change in the master branch as well as @pbsds's suggestion.

Thanks!
