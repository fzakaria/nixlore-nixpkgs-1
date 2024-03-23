From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Sat, 23 Mar 2024 23:29:04 +0000
Message-ID: <287594.c2016630378@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-2016630378
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, lots of newly failing and newly succeeding in there. (even after retrying everything; though most "new failures" is moto which I know to be flaky)

I don't see any new build failures and just to be sure I picked a few things that seemingly failed during e.g. the checkPhase and built locally. Some of them needed a few tries, but that's nothing that should block this branch.
