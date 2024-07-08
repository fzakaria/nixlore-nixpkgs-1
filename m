From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-clock-app: init at 4.0.3
Date: Mon, 08 Jul 2024 15:48:28 +0000
Message-ID: <323469.c2214490453@nixpkgs.nixlore.dev>
In-Reply-To: <323469@nixpkgs.nixlore.dev>
References: <323469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323469#issuecomment-2214490453
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323469-to-release-24.05 origin/release-24.05
cd .worktree/backport-323469-to-release-24.05
git switch --create backport-323469-to-release-24.05
git cherry-pick -x 2bfead0040d8564d2e78a0084e12942c8529837a 3efabb335915d435908c9e01b872dbe17ea857b3 2204726a6d2d2ad16f1de3e17e0cbcd1ad70fb8d
```
