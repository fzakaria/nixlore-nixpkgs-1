From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 127.0.2-2 -> 128.0-2
Date: Tue, 16 Jul 2024 16:47:26 +0000
Message-ID: <326673.c2231384650@nixpkgs.nixlore.dev>
In-Reply-To: <326673@nixpkgs.nixlore.dev>
References: <326673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326673#issuecomment-2231384650
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326673-to-release-24.05 origin/release-24.05
cd .worktree/backport-326673-to-release-24.05
git switch --create backport-326673-to-release-24.05
git cherry-pick -x c17f8b41793c11b9b95e1764f38f6d88142b0f5a
```
