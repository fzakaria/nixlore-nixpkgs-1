From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Wed, 02 Jul 2025 02:16:35 +0000
Message-ID: <420887.c3026118865@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3026118865
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, here's a fixed version. Feel free to approve this PR to use it as-is, or feel free to make your own version.

**Update:** Though, this version prevents `unicode` from loading Unihan data from `/usr/share/unicode`. Perhaps a proper patch that inserts the out dir to `UnicodeDirs` would be better than `substituteInPlace`.

**Update 2:** I fixed this too, inelegantly. I think `patch <<EOF` might be better, but I'm rusty with bash and diff/patch.
