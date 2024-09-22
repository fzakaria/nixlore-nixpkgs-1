From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: update nix-fallback-paths
Date: Sun, 22 Sep 2024 13:44:53 +0000
Message-ID: <343716.c2366794836@nixpkgs.nixlore.dev>
In-Reply-To: <343716@nixpkgs.nixlore.dev>
References: <343716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343716#issuecomment-2366794836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343716-to-release-24.05 origin/release-24.05
cd .worktree/backport-343716-to-release-24.05
git switch --create backport-343716-to-release-24.05
git cherry-pick -x 8999c869a860674baf6ddd81716f81ebc616a21e
```
