From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.8 -> 1.8.1
Date: Thu, 02 Jan 2025 18:22:06 +0000
Message-ID: <369460.c2568185968@nixpkgs.nixlore.dev>
In-Reply-To: <369460@nixpkgs.nixlore.dev>
References: <369460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369460#issuecomment-2568185968
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-369460-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-369460-to-staging-24.11
git switch --create backport-369460-to-staging-24.11
git cherry-pick -x e2448ea1b551599554610c74f697164f0ab2ccd7
```
