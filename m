From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Wed, 14 Aug 2024 14:05:05 +0000
Message-ID: <331717.c2288861668@nixpkgs.nixlore.dev>
In-Reply-To: <331717@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#issuecomment-2288861668
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331717-to-release-24.05 origin/release-24.05
cd .worktree/backport-331717-to-release-24.05
git switch --create backport-331717-to-release-24.05
git cherry-pick -x dc305dc655a051083fe68bcb7696dfd59f011545 ba0d495264c67cdb306a3aa7200e8ed7ebb548ae
```
