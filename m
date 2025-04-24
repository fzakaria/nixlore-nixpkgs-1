From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.82.0 -> 1.82.5
Date: Thu, 24 Apr 2025 11:42:09 +0000
Message-ID: <399849.c2827318674@nixpkgs.nixlore.dev>
In-Reply-To: <399849@nixpkgs.nixlore.dev>
References: <399849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399849#issuecomment-2827318674
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399849-to-release-24.11 origin/release-24.11
cd .worktree/backport-399849-to-release-24.11
git switch --create backport-399849-to-release-24.11
git cherry-pick -x 559fb1d75b998c5eec13743fc6bdc132167b1904
```
