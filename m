From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden: 2023.9.3 -> 2023.10.0
Date: Sun, 05 Nov 2023 17:22:19 +0000
Message-ID: <264945.c1793796455@nixpkgs.nixlore.dev>
In-Reply-To: <264945@nixpkgs.nixlore.dev>
References: <264945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264945#issuecomment-1793796455
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264945-to-release-23.05 origin/release-23.05
cd .worktree/backport-264945-to-release-23.05
git checkout -b backport-264945-to-release-23.05
ancref=$(git merge-base 686a5fca36d6ebc0e2fda1c4fac1717e318c4de5 a6253a52cd23e87893a423e554d92e41aba1ae1e)
git cherry-pick -x $ancref..a6253a52cd23e87893a423e554d92e41aba1ae1e
```
