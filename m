From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: June 2025 releases
Date: Sun, 15 Jun 2025 13:37:01 +0000
Message-ID: <415968.c2973862163@nixpkgs.nixlore.dev>
In-Reply-To: <415968@nixpkgs.nixlore.dev>
References: <415968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415968#issuecomment-2973862163
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415968-to-release-25.05 origin/release-25.05
cd .worktree/backport-415968-to-release-25.05
git switch --create backport-415968-to-release-25.05
git cherry-pick -x 82ae9f6854ae0879d071963411909bd5258062e1 ebdae8aa4abf14367239001baafd20ff4ff38915 28ca61fbbbce889c6b7ce58e56cec4ca78d9d12f 812074ec6c0a68b6349a02ffbc20682374f3edc2 07a0374c57064585cb9851f0ad2e6a4768ab8119 8e924d207b0bab129d1cca232a0a6a2b1418f016 95e572e334a2f6770de023ad73abd9552a58b78f d31ec4cd436add11b646a248cf423d8aa0895b3e 992097b1b291c6a8b9cd49b682e7eef0fd4b9223 efeeb8cd2c20f2a4358e9e38d0869e06f2cc67b4
```
