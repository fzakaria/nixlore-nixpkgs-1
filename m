From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 17 Oct 2025 09:35:02 +0000
Message-ID: <421125.c3414653121@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3414653121
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421125-to-release-25.05 origin/release-25.05
cd .worktree/backport-421125-to-release-25.05
git switch --create backport-421125-to-release-25.05
git cherry-pick -x 4e2614fc0709ff77e40a8f39e2744239ee371826 0a69474ed34ef6a4e82804b4b2d844deb126a1ab 2e46d00d76d3c9690e9713a9c2686c328e3779da c78e6a235962eb272981ea6b16939034c0fde575 64a6ca1114355caca991817cba83c4beb18136e2 22dbee80107516b858abd3d7a45c149a316a78d8 1f173d017207dc039a1c2494fd88c20d757d864c cadcde9f7f04c239c0e187903d524ae57afce569 25f90d7d20c46acd8eca5a8bf1b7f558e0efda02 83b6d2e657e2bbc19d55c48b0a888988014ac805 87977474f1802bb0a5dbc1e5ad60ce7f04624cc7 81dc446ee36274f737a05755af92b74e70e0c07d 3ddee85a175472d063063a3423524f668ed31b86 f7cbf2374b500cc2b87dbba11baa9b4ea03d6086 bacccc39a9cfd80b62940002f0c656add2aa3619 028af7c17dacf56953cafd8a19aaecd12edf7921 0ef545933fb1a707b70cb94b475a07343aa9ae7e
```
