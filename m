From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfpx: drop
Date: Tue, 20 May 2025 16:01:50 +0000
Message-ID: <409063.c2895036209@nixpkgs.nixlore.dev>
In-Reply-To: <409063@nixpkgs.nixlore.dev>
References: <409063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409063#issuecomment-2895036209
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409063-to-release-25.05 origin/release-25.05
cd .worktree/backport-409063-to-release-25.05
git switch --create backport-409063-to-release-25.05
git cherry-pick -x ced8a6aef6f2cab09a8d7650d4ee333114d11bcb
```
