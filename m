From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: flag with `knownVulnerabilities`
Date: Wed, 04 Dec 2024 09:29:47 +0000
Message-ID: <361567.c2516681441@nixpkgs.nixlore.dev>
In-Reply-To: <361567@nixpkgs.nixlore.dev>
References: <361567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361567#issuecomment-2516681441
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-361567-to-release-24.05 origin/release-24.05
cd .worktree/backport-361567-to-release-24.05
git switch --create backport-361567-to-release-24.05
git cherry-pick -x 384f6f592b99f7ed384da7282d6aa6166eae075b
```
