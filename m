From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: 10.8.11 -> 10.8.12
Date: Wed, 29 Nov 2023 18:20:05 +0000
Message-ID: <268603.c1832466575@nixpkgs.nixlore.dev>
In-Reply-To: <268603@nixpkgs.nixlore.dev>
References: <268603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268603#issuecomment-1832466575
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-268603-to-release-23.11 origin/release-23.11
cd .worktree/backport-268603-to-release-23.11
git switch --create backport-268603-to-release-23.11
git cherry-pick -x 161368a1e485e606ca84afbd850109c3f911d1ad
```
