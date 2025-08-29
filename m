From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] git-annex: apply workaround for test failure with git 2.50
Date: Fri, 29 Aug 2025 16:10:57 +0000
Message-ID: <424682.c3237549897@nixpkgs.nixlore.dev>
In-Reply-To: <424682@nixpkgs.nixlore.dev>
References: <424682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424682#issuecomment-3237549897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424682-to-release-25.05 origin/release-25.05
cd .worktree/backport-424682-to-release-25.05
git switch --create backport-424682-to-release-25.05
git cherry-pick -x 75542a9b8781b58538ec3755fdc3816c67c7a166
```
