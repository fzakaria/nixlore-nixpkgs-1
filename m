From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.4.1 -> 1.4.2
Date: Wed, 10 Jan 2024 13:26:42 +0000
Message-ID: <280006.c1884849346@nixpkgs.nixlore.dev>
In-Reply-To: <280006@nixpkgs.nixlore.dev>
References: <280006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280006#issuecomment-1884849346
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-280006-to-release-23.11 origin/release-23.11
cd .worktree/backport-280006-to-release-23.11
git switch --create backport-280006-to-release-23.11
git cherry-pick -x eeff187c4433bf40992cd7d77ede376c992f2b03
```
