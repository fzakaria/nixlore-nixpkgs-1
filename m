From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 7.2.6 -> 7.2.7
Date: Fri, 04 Oct 2024 04:54:20 +0000
Message-ID: <346200.c2392819861@nixpkgs.nixlore.dev>
In-Reply-To: <346200@nixpkgs.nixlore.dev>
References: <346200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346200#issuecomment-2392819861
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346200-to-release-24.05 origin/release-24.05
cd .worktree/backport-346200-to-release-24.05
git switch --create backport-346200-to-release-24.05
git cherry-pick -x 85ab36bb84152ff154f5d9a0b05a8bc8b3d6c2f9
```
