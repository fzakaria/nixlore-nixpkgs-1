From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] srcOnly: reflink if possible and preserve attributes
Date: Mon, 27 May 2024 10:02:16 +0000
Message-ID: <314935.c2133127090@nixpkgs.nixlore.dev>
In-Reply-To: <314935@nixpkgs.nixlore.dev>
References: <314935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314935#issuecomment-2133127090
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem like the sort of change we would normally backport?

There's no reason not to. GHC now uses `srcOnly` on a pretty big source tree, so my hope is this speeds up builds a little bit.

> It also seems weird to me to add the backport label to the original PR _after_ it's been reviewed.

I made this PR way before branch-off, so this occurred to me later.
