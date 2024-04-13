From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix various metadata urls
Date: Sat, 13 Apr 2024 07:59:32 +0000
Message-ID: <299293.c2053564482@nixpkgs.nixlore.dev>
In-Reply-To: <299293@nixpkgs.nixlore.dev>
References: <299293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299293#issuecomment-2053564482
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix your previous commit, `git commit --amend` is nice, it changes your last commit instead of making a new one.

If you already made a new one (like this merge commit here), you might want to use `git rebase HEAD~2` to rebase the last two commits before HEAD. You might also want to add `-i` cli flag for interactive mode. You likely want to `pick` the oldest commit, and `squash` the newer commits. If you want to change the message of a commit you can also use `reword`. The editor opened by `git rebase` as well as `man git-rebase` should give more detailed info.

Be aware all of these require force pushes and therefore are only advised to be used on forks you own and use for PRs. Never force push to production repos.
