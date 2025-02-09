From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: allow overriding display name in steam
Date: Sun, 09 Feb 2025 18:38:21 +0000
Message-ID: <378855.c2646474063@nixpkgs.nixlore.dev>
In-Reply-To: <378855@nixpkgs.nixlore.dev>
References: <378855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378855#issuecomment-2646474063
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378855-to-release-24.11 origin/release-24.11
cd .worktree/backport-378855-to-release-24.11
git switch --create backport-378855-to-release-24.11
git cherry-pick -x 930725442efd7864c46d47154919f12bb5f0f43c
```
