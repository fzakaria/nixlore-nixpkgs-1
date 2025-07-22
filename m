From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vector: add option to disable the configuration validation
Date: Tue, 22 Jul 2025 16:07:40 +0000
Message-ID: <425119.c3103601238@nixpkgs.nixlore.dev>
In-Reply-To: <425119@nixpkgs.nixlore.dev>
References: <425119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425119#issuecomment-3103601238
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425119-to-release-25.05 origin/release-25.05
cd .worktree/backport-425119-to-release-25.05
git switch --create backport-425119-to-release-25.05
git cherry-pick -x 6b4ce1ee231c408f467b3f3efd6c31533d483c44
```
