From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: 2.76 -> 2.77
Date: Fri, 25 Oct 2024 21:30:07 +0000
Message-ID: <346289.c2438907961@nixpkgs.nixlore.dev>
In-Reply-To: <346289@nixpkgs.nixlore.dev>
References: <346289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346289#issuecomment-2438907961
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following, but still no luck:
```
 …/nixpkgs HEAD ❯ git rebase --continue
fatal: no rebase in progress

 …/nixpkgs HEAD ❯ git rebase -i HEAD~2
Successfully rebased and updated detached HEAD.

 …/nixpkgs HEAD ❯ git rebase --continue
fatal: no rebase in progress

 …/nixpkgs HEAD ❯ git push --force-with-lease
fatal: You are not currently on a branch.
To push the history leading to the current (detached HEAD)
state now, use

    git push origin HEAD:<name-of-remote-branch>
```
Thanks again for helping me work through this.
