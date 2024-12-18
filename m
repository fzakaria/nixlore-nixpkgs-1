From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: 0.11.0 -> 0.11.1
Date: Wed, 18 Dec 2024 19:00:09 +0000
Message-ID: <366220.c2552059307@nixpkgs.nixlore.dev>
In-Reply-To: <366220@nixpkgs.nixlore.dev>
References: <366220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366220#issuecomment-2552059307
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366220-to-release-24.05 origin/release-24.05
cd .worktree/backport-366220-to-release-24.05
git switch --create backport-366220-to-release-24.05
git cherry-pick -x a0c8eae02c5842b659fa410d41181abcf9405735
```
