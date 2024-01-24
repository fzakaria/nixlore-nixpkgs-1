From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pomegranate: 1.0.0 -> 0.14.8
Date: Wed, 24 Jan 2024 09:50:06 +0000
Message-ID: <282436.c1907776233@nixpkgs.nixlore.dev>
In-Reply-To: <282436@nixpkgs.nixlore.dev>
References: <282436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282436#issuecomment-1907776233
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282436-to-release-23.11 origin/release-23.11
cd .worktree/backport-282436-to-release-23.11
git switch --create backport-282436-to-release-23.11
git cherry-pick -x 93ccb53d87411544be45692fd8662f83982f4809
```
