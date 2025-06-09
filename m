From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.6 -> 20.1.8
Date: Mon, 09 Jun 2025 10:21:08 +0000
Message-ID: <414615.c2955365305@nixpkgs.nixlore.dev>
In-Reply-To: <414615@nixpkgs.nixlore.dev>
References: <414615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414615#issuecomment-2955365305
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I just need to rename the commit and PR or do some git magic?

You could just do the commit message yourself.  The default git one is just quite good and contains all the information.

> Tried `git revert` and got:
> 
> ```
> Auto-merging pkgs/development/compilers/llvm/common/llvm/default.nix
> On branch feat/llvm-20.1.6
> nothing to commit, working tree clean
> ```

This is probably because you were running it on this branch, which already has the change reverted? I imagine if you hard reset the branch to its base then the revert would work.
