From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check: run "checks" in one workflow
Date: Fri, 13 Jun 2025 09:32:44 +0000
Message-ID: <416369.c2969729581@nixpkgs.nixlore.dev>
In-Reply-To: <416369@nixpkgs.nixlore.dev>
References: <416369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416369#issuecomment-2969729581
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-416369-to-release-24.11 origin/release-24.11
cd .worktree/backport-416369-to-release-24.11
git switch --create backport-416369-to-release-24.11
git cherry-pick -x f11b58a7a099b701c3d929ea2cded036a0a5dafd
```
