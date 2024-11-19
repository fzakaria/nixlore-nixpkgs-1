From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.71.123 -> 1.73.89
Date: Tue, 19 Nov 2024 20:12:22 +0000
Message-ID: <355751.c2486656630@nixpkgs.nixlore.dev>
In-Reply-To: <355751@nixpkgs.nixlore.dev>
References: <355751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355751#issuecomment-2486656630
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355751-to-release-24.05 origin/release-24.05
cd .worktree/backport-355751-to-release-24.05
git switch --create backport-355751-to-release-24.05
git cherry-pick -x e9f6aeb2fd67bfe2dee9f0469b43072c3b5f7385
```
