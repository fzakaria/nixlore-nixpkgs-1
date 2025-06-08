From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.keepassxc: enable dconf
Date: Sun, 08 Jun 2025 01:20:55 +0000
Message-ID: <389288.c2953367784@nixpkgs.nixlore.dev>
In-Reply-To: <389288@nixpkgs.nixlore.dev>
References: <389288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389288#issuecomment-2953367784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-389288-to-release-25.05 origin/release-25.05
cd .worktree/backport-389288-to-release-25.05
git switch --create backport-389288-to-release-25.05
git cherry-pick -x e91a6f4594d13abb104f3b3e8c92c9d51f310559
```
