From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 17:11:13 +0000
Message-ID: <270967.c1832358222@nixpkgs.nixlore.dev>
In-Reply-To: <270967@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#issuecomment-1832358222
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270967-to-release-23.11 origin/release-23.11
cd .worktree/backport-270967-to-release-23.11
git switch --create backport-270967-to-release-23.11
git cherry-pick -x 45f3f29207f930a3072a52dd9323cebedff8a067 ff2ee568db84efb3746c48b0aff955e40d211249 2bae6aae50dd83047cff98cc84a96b0ce2516bd4 cac88ff0f1468986f4c2f127855cf2a58463a83b 0ec4898213268a6fd8693547c2127ba4286ad802 0fc9c809bfa6f04c9f7d953afa0c7325870da5b9
```
