From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-08-19
Date: Thu, 22 Aug 2024 16:58:53 +0000
Message-ID: <335905.c2305230455@nixpkgs.nixlore.dev>
In-Reply-To: <335905@nixpkgs.nixlore.dev>
References: <335905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335905#issuecomment-2305230455
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335905-to-release-24.05 origin/release-24.05
cd .worktree/backport-335905-to-release-24.05
git switch --create backport-335905-to-release-24.05
git cherry-pick -x 2e7e0134c4aa07b063ba23ef4dbb75afc5dade00 503a4acb5e8e1cc9827cbcec1b6e10e8e53d95bc
```
