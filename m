From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: 2.76 -> 2.77
Date: Fri, 25 Oct 2024 02:31:04 +0000
Message-ID: <346289.c2436687608@nixpkgs.nixlore.dev>
In-Reply-To: <346289@nixpkgs.nixlore.dev>
References: <346289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346289#issuecomment-2436687608
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I went through the two edits but ran into some trouble on the last step:
```
 …/nixpkgs HEAD ❯ git force --push-with-lease
git: 'force' is not a git command. See 'git --help'.

 …/nixpkgs HEAD ❯ git push --force-with-lease
fatal: You are not currently on a branch.
To push the history leading to the current (detached HEAD)
state now, use

    git push origin HEAD:<name-of-remote-branch>
```
Not sure how to proceed.
