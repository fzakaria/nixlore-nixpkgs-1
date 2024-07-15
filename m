From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.6+k3s1 -> 1.29.6+k3s2
Date: Mon, 15 Jul 2024 12:51:34 +0000
Message-ID: <327248.c2228433416@nixpkgs.nixlore.dev>
In-Reply-To: <327248@nixpkgs.nixlore.dev>
References: <327248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327248#issuecomment-2228433416
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327248-to-release-24.05 origin/release-24.05
cd .worktree/backport-327248-to-release-24.05
git switch --create backport-327248-to-release-24.05
git cherry-pick -x c2e6a0cf7ffa1663072ac5f9af79443bb66a0198
```
