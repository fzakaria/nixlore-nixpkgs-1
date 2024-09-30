From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2024-09-30
Date: Mon, 30 Sep 2024 17:17:09 +0000
Message-ID: <345534.c2383754471@nixpkgs.nixlore.dev>
In-Reply-To: <345534@nixpkgs.nixlore.dev>
References: <345534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345534#issuecomment-2383754471
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345534-to-release-24.05 origin/release-24.05
cd .worktree/backport-345534-to-release-24.05
git switch --create backport-345534-to-release-24.05
git cherry-pick -x 5e8d28572a313515bc65ff11e4f642c9f72107f0 30c52da8a124c7396d3f60ccdaf5ed0ad7250ef3 8fa87fa112a0897411c3cbb859dac9c5c82cccf0 20380379dba41ba46a4a597b7afd74f5560acea6 7df132ae3e345ab8d41452e514e4548b1571b475 6290efed1503c0fe7095e612aded8a9476368a40 6c12dc70050611ec8d50343245d541336226c5c8 0ea0c2a7c6619b15e0dd9247bdd1d0cd62f28382 88746a794398da15142f91d42c829a4336616596
```
