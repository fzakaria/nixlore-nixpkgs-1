From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Fri, 16 Aug 2024 13:47:29 +0000
Message-ID: <326678.c2293545314@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2293545314
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased it myself. I hope thats ok. What I did (assuming `origin` is `NixOS/nixpkgs` and `D3vil0p3r` is your fork):
```shell
git checkout master
git pull origin master
git checkout patch-3
git reset --hard HEAD~1 # get rid of the merge conflict
git rebase -i HEAD~2 # interactively squash your two commits
git rebase master
git push D3vil0p3r patch-3 --force
```
