From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.35.0 -> 0.35.1
Date: Wed, 05 Jun 2024 07:41:03 +0000
Message-ID: <316125.c2149100076@nixpkgs.nixlore.dev>
In-Reply-To: <316125@nixpkgs.nixlore.dev>
References: <316125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316125#issuecomment-2149100076
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316125-to-release-24.05 origin/release-24.05
cd .worktree/backport-316125-to-release-24.05
git switch --create backport-316125-to-release-24.05
git cherry-pick -x 9f83bd8ca3c55511c117e21df2c275aa74937f50
```
