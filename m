From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.15.2-2 -> 1.16.1-1
Date: Sun, 22 Dec 2024 06:14:19 +0000
Message-ID: <367029.c2558345921@nixpkgs.nixlore.dev>
In-Reply-To: <367029@nixpkgs.nixlore.dev>
References: <367029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367029#issuecomment-2558345921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367029-to-release-24.11 origin/release-24.11
cd .worktree/backport-367029-to-release-24.11
git switch --create backport-367029-to-release-24.11
git cherry-pick -x 0d0f0be9478a493c4712a9bfccdccb47486a95e3
```
