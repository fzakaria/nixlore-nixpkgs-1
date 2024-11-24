From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Sun, 24 Nov 2024 19:46:36 +0000
Message-ID: <356732.c2496200114@nixpkgs.nixlore.dev>
In-Reply-To: <356732@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#issuecomment-2496200114
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356732-to-release-24.11 origin/release-24.11
cd .worktree/backport-356732-to-release-24.11
git switch --create backport-356732-to-release-24.11
git cherry-pick -x 73df63f8ef1e0a578ed047428491bd02588c9f11 de69ff528bb5f3028f4c8f303b170c5fb83f9f8b 749a6fe1adb3a8bd9e9013d524e4fbae5ca6e901 9966353ee7cd830cb25b60d2360a3a0069802426 8bdfc5eca22d86b70b53f5422e273b29be20a3dc e1e2193dff2750fb33b8c115a21498e322879a71 4255d7a658c0b247588f38a64b96eaa7b74f8357 51da8b6b00c2b18b6a2fac9bc15e6fd67932396b 6646eeb500eeb27b8bcd56b9910fa967bf8ba410 89981f1968f2047bc7b860a726a8e6bf9b292711 352f462ad9d2aa2cde75fdd8f1734e86402a3ff6 97c3fa4ebd116c8e4983325afb87e5e7043cd092 b6c3e15ee52784dab633c8612dd5f20d3b3f011a 6c258ee2bd97c5211e582a59398cb1765f77ebb3
```
