From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.6 -> 20.1.8
Date: Mon, 09 Jun 2025 03:40:05 +0000
Message-ID: <414615.c2954546551@nixpkgs.nixlore.dev>
In-Reply-To: <414615@nixpkgs.nixlore.dev>
References: <414615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414615#issuecomment-2954546551
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried `git revert` and got:
```
Auto-merging pkgs/development/compilers/llvm/common/llvm/default.nix
On branch feat/llvm-20.1.6
nothing to commit, working tree clean
```

Tried `git cherry-pick` on a GitHub made revert:
```
Auto-merging pkgs/development/compilers/llvm/common/llvm/default.nix
On branch feat/llvm-20.1.6
You are currently cherry-picking commit 11bcc51e079a.
  (all conflicts fixed: run "git cherry-pick --continue")
  (use "git cherry-pick --skip" to skip this patch)
  (use "git cherry-pick --abort" to cancel the cherry-pick operation)

nothing to commit, working tree clean
The previous cherry-pick is now empty, possibly due to conflict resolution.
If you wish to commit it anyway, use:

    git commit --allow-empty

Otherwise, please use 'git cherry-pick --skip'
```

I have no idea why this is happening.
