From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-headless-client: 1.4.8 -> 1.5.0
Date: Fri, 13 Jun 2025 06:32:59 +0000
Message-ID: <415736.c2969227543@nixpkgs.nixlore.dev>
In-Reply-To: <415736@nixpkgs.nixlore.dev>
References: <415736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415736#issuecomment-2969227543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415736-to-release-25.05 origin/release-25.05
cd .worktree/backport-415736-to-release-25.05
git switch --create backport-415736-to-release-25.05
git cherry-pick -x 3c30885918bb5895300617356633d4e1e3b35f88
```
