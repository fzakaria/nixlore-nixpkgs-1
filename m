From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slskd: 0.21.3 -> 0.21.4
Date: Mon, 30 Sep 2024 20:56:02 +0000
Message-ID: <344958.c2384129942@nixpkgs.nixlore.dev>
In-Reply-To: <344958@nixpkgs.nixlore.dev>
References: <344958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344958#issuecomment-2384129942
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344958-to-release-24.05 origin/release-24.05
cd .worktree/backport-344958-to-release-24.05
git switch --create backport-344958-to-release-24.05
git cherry-pick -x 5f34e0d6628937002f0e246f0aed07c802c94f34 29fea16b3d45cc6f85b9ccafbf31a88d3c71aff6 8acd29403227d63ac3b3009d4fb5d46dbe0beb5d 02464bd414598482d356902e758bd544a74fb951 d4735e4f99648afce30ffc13f7b3f4133a12697c
```
