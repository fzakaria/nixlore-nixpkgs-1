From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: replace dbus workaround with upstream patch
Date: Tue, 28 Nov 2023 02:50:41 +0000
Message-ID: <270536.c1828976654@nixpkgs.nixlore.dev>
In-Reply-To: <270536@nixpkgs.nixlore.dev>
References: <270536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270536#issuecomment-1828976654
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-270536-to-release-23.05 origin/release-23.05
cd .worktree/backport-270536-to-release-23.05
git switch --create backport-270536-to-release-23.05
git cherry-pick -x a72f24ef3bf6538b1dbb5d024e7b0f9517dddb72
```
