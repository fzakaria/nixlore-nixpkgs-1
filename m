From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] introduce lua aliases
Date: Sat, 14 Oct 2023 21:38:00 +0000
Message-ID: <261108.c1763187594@nixpkgs.nixlore.dev>
In-Reply-To: <261108@nixpkgs.nixlore.dev>
References: <261108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261108#issuecomment-1763187594
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't build anything (as expected)
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/261108/head:refs/nixpkgs-review/1
remote: Enumerating objects: 28, done.
remote: Counting objects: 100% (22/22), done.
remote: Compressing objects: 100% (14/14), done.
remote: Total 28 (delta 11), reused 9 (delta 7), pack-reused 6
Unpacking objects: 100% (28/28), 19.88 KiB | 363.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   e36211cb358b..51aeb5d3e481  master     -> refs/nixpkgs-review/0
$ git worktree add /home/teto/.cache/nixpkgs-review/pr-261108-1/nixpkgs 51aeb5d3e481f7e4f3aa4875f41cd67526c93fa7
Preparing worktree (detached HEAD 51aeb5d3e481)
Updating files: 100% (37581/37581), done.
HEAD is now at 51aeb5d3e481 Merge pull request #260959 from devusb/chiaki4deck
$ git merge --no-commit --no-ff 0be613cb817c4a292080e2057d6fe1ab6e8c1193
Automatic merge went well; stopped before committing as requested
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/261108

```
