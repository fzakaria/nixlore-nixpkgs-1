From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.15.6 -> 0.15.7
Date: Thu, 23 Jan 2025 15:51:06 +0000
Message-ID: <375709.c2610179286@nixpkgs.nixlore.dev>
In-Reply-To: <375709@nixpkgs.nixlore.dev>
References: <375709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375709#issuecomment-2610179286
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375709-to-release-24.11 origin/release-24.11
cd .worktree/backport-375709-to-release-24.11
git switch --create backport-375709-to-release-24.11
git cherry-pick -x 371f452296f78437afef7012ea188c53e954071e
```
