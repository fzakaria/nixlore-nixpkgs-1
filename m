From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Sat, 06 Apr 2024 16:52:09 +0000
Message-ID: <296713.c2041136699@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2041136699
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol both the `.desktop` files have executables that are not in the path, that means for people who try to open the game via its icon (as I do) it won't work.

Can you not build the 32-bit version via `pkgsi686Linux.etlegacy`? The 32-bit version is by far the most popular version as most ET mods and most online servers are 32-bit.
