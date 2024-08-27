From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webtorrent_desktop: update and use latest electron
Date: Tue, 27 Aug 2024 20:29:09 +0000
Message-ID: <320293.c2313453794@nixpkgs.nixlore.dev>
In-Reply-To: <320293@nixpkgs.nixlore.dev>
References: <320293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320293#issuecomment-2313453794
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-320293-to-release-24.05 origin/release-24.05
cd .worktree/backport-320293-to-release-24.05
git switch --create backport-320293-to-release-24.05
git cherry-pick -x 62db0a59de47a0d343bb7bedd4e65ebad135d66d
```
