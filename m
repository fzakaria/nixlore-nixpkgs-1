From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sat, 28 Dec 2024 13:15:39 +0000
Message-ID: <333546.c2564323084@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2564323084
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on top of master and cherry-picked c578c48b7f0bdecaf6c6eb6cef4678f2223b29a9, and it seems like #360207 is working, but building stats is still bogged down by other stuff too...

Here's a build log of `stats` with c578c48b7f0bdecaf6c6eb6cef4678f2223b29a9 cherry picked:
https://gist.githubusercontent.com/DontEatOreo/9876a59f5e2be5c94475b7809679ffd3/raw/5262a3d9299e06305916bf7a44ad9b8ba895d6a2/2024-12-28-building-stats-with-pr-360207
