From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Fri, 16 Aug 2024 11:49:24 +0000
Message-ID: <326678.c2293363426@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2293363426
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador @kirillrdy sorry for my naive question: I solved the conflict by web GitHub. On my host, I tried to rebase but after my last commits (above) I see a further commit (25aaa8171) that creates conflicts when I run `git rebase -i`. So I cannot squash my commits. How can I deal with it? Should I just `git rebase --skip` and ignore those messages?

When I run `git rebase -i HEAD~3` I get:
```
pick 5700ca64e gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
pick 0a38f9fc1 Update package.nix
pick a39e2cff7 Merge pull request #335036 from Mic92/bandwhich
pick a46c4c831 espflash: 3.1.0 -> 3.1.1
pick 7f2b9c10d Revert "bandwhich: 0.22.2 -> 0.22.2-unstable-2024-08-13"

# Rebase f9d802139..2c839f06b onto f9d802139 (5 commands)
```
so, the last two commits make the conflicting issue when I try to squash my commits.
