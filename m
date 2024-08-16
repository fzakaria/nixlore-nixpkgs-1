From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Fri, 16 Aug 2024 12:03:28 +0000
Message-ID: <326678.c2293383502@nixpkgs.nixlore.dev>
In-Reply-To: <326678@nixpkgs.nixlore.dev>
References: <326678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326678#issuecomment-2293383502
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm trying is to squash my 2 commits, and when I get the conflict messages from the other two commits, I run:
```
git rebase --continue
git add -A
```
but I don't know if it is the right path. If I push it, I expect this PR could have also those changes of
```
a46c4c831 espflash: 3.1.0 -> 3.1.1
7f2b9c10d Revert "bandwhich: 0.22.2 -> 0.22.2-unstable-2024-08-13"
```
