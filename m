From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] imagemagick: 7.1.1-19 -> 7.1.1-21
Date: Mon, 30 Oct 2023 09:44:37 +0000
Message-ID: <263344.c1784825473@nixpkgs.nixlore.dev>
In-Reply-To: <263344@nixpkgs.nixlore.dev>
References: <263344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263344#issuecomment-1784825473
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I agree that this was merged into 23.05 too fast, sorry about that.

It appears that this failure in 7.1.1-21 is isolated to i686-linux? The same failure happened for other archs in 7.1.1-20, but this was reverted and not merged into 23.05.

Broken 7.1.1-20 update, reverted:
- https://github.com/NixOS/nixpkgs/pull/260245
- https://github.com/NixOS/nixpkgs/pull/263099
- https://github.com/NixOS/nixpkgs/pull/263183

7.1.1-21 update, backported:
- https://github.com/NixOS/nixpkgs/pull/263198
- https://github.com/NixOS/nixpkgs/pull/263344

Should we revert this PR #263344 ?
