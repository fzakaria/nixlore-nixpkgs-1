From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{labels,reviewers}: fix concurrency groups for nested workflows
Date: Fri, 13 Jun 2025 16:05:27 +0000
Message-ID: <416448.c2970847418@nixpkgs.nixlore.dev>
In-Reply-To: <416448@nixpkgs.nixlore.dev>
References: <416448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416448#issuecomment-2970847418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-416448-to-release-24.11 origin/release-24.11
cd .worktree/backport-416448-to-release-24.11
git switch --create backport-416448-to-release-24.11
git cherry-pick -x 7ba7720b28cc03d44d5ad1f5931ad4a88e068470 6793e238faeffcb58f1f6e1241c7390649fb8197
```
