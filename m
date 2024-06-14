From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron: 28.3.1 -> 28.3.3, 29.4.0 -> 29.4.2, 30.0.6 -> 30.1.1
Date: Fri, 14 Jun 2024 07:37:14 +0000
Message-ID: <317044.c2167424042@nixpkgs.nixlore.dev>
In-Reply-To: <317044@nixpkgs.nixlore.dev>
References: <317044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317044#issuecomment-2167424042
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-317044-to-release-23.11 origin/release-23.11
cd .worktree/backport-317044-to-release-23.11
git switch --create backport-317044-to-release-23.11
git cherry-pick -x 7f0243c8fe6a8dbf11cc79edf6b890506d2646a7 c391e6c7e929b5333f2fe2ad4f9591a96b032096 df4ae42c07540bfdeea1243052707e02979eb556 290687fa3ad8a922886d890b6f33c148a16a21fe 8fae4e54b1661fd1c4859cb82eeb75e66ba635e9
```
