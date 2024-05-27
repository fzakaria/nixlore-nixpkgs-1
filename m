From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{16,17,git}: reenable LLVMgold plugin
Date: Mon, 27 May 2024 19:25:39 +0000
Message-ID: <273788.c2133965170@nixpkgs.nixlore.dev>
In-Reply-To: <273788@nixpkgs.nixlore.dev>
References: <273788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273788#issuecomment-2133965170
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-273788-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-273788-to-staging-23.11
git switch --create backport-273788-to-staging-23.11
git cherry-pick -x 6db6c6df7b29062f980150435cf357efee22d13b 3e8355df84c7352c908bfbe3ac0231c9d6ea24a2
```
