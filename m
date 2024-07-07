From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 4.3.3 -> 4.3.4
Date: Sun, 07 Jul 2024 01:51:44 +0000
Message-ID: <325027.c2212238413@nixpkgs.nixlore.dev>
In-Reply-To: <325027@nixpkgs.nixlore.dev>
References: <325027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325027#issuecomment-2212238413
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325027-to-release-24.05 origin/release-24.05
cd .worktree/backport-325027-to-release-24.05
git switch --create backport-325027-to-release-24.05
git cherry-pick -x 9f6126c3baa4bb81508ae3aeb72dcd7b97c3b1ca
```
