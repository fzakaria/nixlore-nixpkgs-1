From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 25.0.5 -> 25.0.6
Date: Sat, 21 Sep 2024 06:02:40 +0000
Message-ID: <343113.c2365018052@nixpkgs.nixlore.dev>
In-Reply-To: <343113@nixpkgs.nixlore.dev>
References: <343113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343113#issuecomment-2365018052
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343113-to-release-24.05 origin/release-24.05
cd .worktree/backport-343113-to-release-24.05
git switch --create backport-343113-to-release-24.05
git cherry-pick -x fcb30ff38b578ab4b19271de14f6acb5c63d5bb4
```
