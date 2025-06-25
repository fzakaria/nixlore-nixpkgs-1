From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netgen: 6.2.2501 -> 6.2.2504
Date: Wed, 25 Jun 2025 06:51:38 +0000
Message-ID: <417423.c3003581042@nixpkgs.nixlore.dev>
In-Reply-To: <417423@nixpkgs.nixlore.dev>
References: <417423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417423#issuecomment-3003581042
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417423-to-release-25.05 origin/release-25.05
cd .worktree/backport-417423-to-release-25.05
git switch --create backport-417423-to-release-25.05
git cherry-pick -x 4e3d543f4dd36b7573b1f5ce344d89e519839fac d79bf12714703a6f316360b9361baeea43c4639b ed83268acabc365dd8de9c63f1e883518c83fc97
```
