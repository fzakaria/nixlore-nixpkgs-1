From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macholib: init at 1.16.3
Date: Sat, 28 Sep 2024 14:13:16 +0000
Message-ID: <344926.c2380654140@nixpkgs.nixlore.dev>
In-Reply-To: <344926@nixpkgs.nixlore.dev>
References: <344926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344926#issuecomment-2380654140
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are several ways, but the first way that comes to mind is `git reset --soft HEAD~1` to undo the current commit and keep the changes in the staging area, then make two new commits

> There are several ways, but the first way that comes to mind is `git reset --soft HEAD~1` to undo the current commit and keep the changes in the staging area, then make two new commits

I asked in matrix as well but apparently there is a too called `git-revise` when you do `git revise -i <commit-hash>` it gives you an interactive persion to pick, sqrash, index & etc.
