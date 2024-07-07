From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: unstable-2024-01-02 -> 24.0.0
Date: Sun, 07 Jul 2024 19:40:12 +0000
Message-ID: <318203.c2212548838@nixpkgs.nixlore.dev>
In-Reply-To: <318203@nixpkgs.nixlore.dev>
References: <318203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318203#issuecomment-2212548838
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318203-to-release-24.05 origin/release-24.05
cd .worktree/backport-318203-to-release-24.05
git switch --create backport-318203-to-release-24.05
git cherry-pick -x a81c0cd8ab2cf6c9cbe72a37364a778626669b91 66a06e2861835ea424da753558b1b5a3e3f36ec7 d748c85b585a010431788b42db41caf63f1a963b
```
