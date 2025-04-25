From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Fri, 25 Apr 2025 13:22:24 +0000
Message-ID: <375774.c2830422065@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2830422065
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375774-to-release-24.11 origin/release-24.11
cd .worktree/backport-375774-to-release-24.11
git switch --create backport-375774-to-release-24.11
git cherry-pick -x 2b2a13782b6842091e943a62f6d7f7116d89cc12 c312f6f8187eefb9c860bc54d1e508490f20c94a
```
