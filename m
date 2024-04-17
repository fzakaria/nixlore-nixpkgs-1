From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix startup when authType = "none"
Date: Wed, 17 Apr 2024 19:47:26 +0000
Message-ID: <304052.c2062095061@nixpkgs.nixlore.dev>
In-Reply-To: <304052@nixpkgs.nixlore.dev>
References: <304052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304052#issuecomment-2062095061
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-304052-to-release-23.11 origin/release-23.11
cd .worktree/backport-304052-to-release-23.11
git switch --create backport-304052-to-release-23.11
git cherry-pick -x 90e673b1b8e32cd66c7311cb9036a2d2cf32ee4a
```
