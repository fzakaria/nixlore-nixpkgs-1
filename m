From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-timelogs: 0.4.0 -> 0.5.0
Date: Wed, 18 Dec 2024 14:18:05 +0000
Message-ID: <366047.c2551439165@nixpkgs.nixlore.dev>
In-Reply-To: <366047@nixpkgs.nixlore.dev>
References: <366047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366047#issuecomment-2551439165
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366047-to-release-24.05 origin/release-24.05
cd .worktree/backport-366047-to-release-24.05
git switch --create backport-366047-to-release-24.05
git cherry-pick -x bce20fbf37dd2d2e1396e9973a19288465c6bd37
```
