From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Mon, 07 Jul 2025 18:03:01 +0000
Message-ID: <421115.c3046090525@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#issuecomment-3046090525
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I applied suggestion about glibc, fixed missing header on ncurses and we discussed pkg-config patch upstreaming. And here is succesful build: [gcc-14](https://builds.sr.ht/~kaction/job/1525751), [gcc-15](https://builds.sr.ht/~kaction/job/1525830)
@Ma27  Anything else before the PR can be merged?

I'd rather bump bash and fix m4 in different PRs.
