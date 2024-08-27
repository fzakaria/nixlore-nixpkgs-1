From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.08.13.08.02.stable_04 -> 0.2024.08.20.08.02.stable_00
Date: Tue, 27 Aug 2024 13:13:20 +0000
Message-ID: <337690.c2312529380@nixpkgs.nixlore.dev>
In-Reply-To: <337690@nixpkgs.nixlore.dev>
References: <337690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337690#issuecomment-2312529380
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337690-to-release-24.05 origin/release-24.05
cd .worktree/backport-337690-to-release-24.05
git switch --create backport-337690-to-release-24.05
git cherry-pick -x 51265569687ef6af8e82f6af608afee5942277b5
```
