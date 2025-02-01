From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prrte: fix to make multi-node openmpi jobs work out-of-the-box
Date: Sat, 01 Feb 2025 17:00:26 +0000
Message-ID: <377967.c2629027812@nixpkgs.nixlore.dev>
In-Reply-To: <377967@nixpkgs.nixlore.dev>
References: <377967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377967#issuecomment-2629027812
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK TBH I am not familiar enough with the multi node setup etc to put a strong opinion regarding the actual solution we downstream maintainers should implement and the kind of complicated potential situations one can reach. Still though, I'm pretty sure that just for the sake of making the whole world a bit better (and not only our own little corner), it would have been nice if upstream wouldn't have silently fail like that.

In either case though, this PR LGTM.
