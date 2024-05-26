From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.2.2 -> 15.3.7, teleport_14: 14.3.0 -> 14.3.20, teleport_13: remove
Date: Sun, 26 May 2024 21:44:26 +0000
Message-ID: <314573.c2132405280@nixpkgs.nixlore.dev>
In-Reply-To: <314573@nixpkgs.nixlore.dev>
References: <314573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314573#issuecomment-2132405280
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314573-to-release-24.05 origin/release-24.05
cd .worktree/backport-314573-to-release-24.05
git switch --create backport-314573-to-release-24.05
git cherry-pick -x 1f8006a22caadcdc90b70d347c42eb1a24f6d7dd 0830e6694d94fb421e7ca8c575e7a62675de3ee5 07709ea9366b44e50f124562cb387722c152b4cc
```
