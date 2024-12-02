From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: 17.37.1 -> 17.37.2
Date: Mon, 02 Dec 2024 17:28:26 +0000
Message-ID: <360743.c2512231460@nixpkgs.nixlore.dev>
In-Reply-To: <360743@nixpkgs.nixlore.dev>
References: <360743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360743#issuecomment-2512231460
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360743-to-release-24.11 origin/release-24.11
cd .worktree/backport-360743-to-release-24.11
git switch --create backport-360743-to-release-24.11
git cherry-pick -x 971dc5da77c433d2618a15b02ed2e33ab259f13c
```
