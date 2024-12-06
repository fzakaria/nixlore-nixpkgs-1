From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_git-open_3.0.0_=E2=86=92_3.1.0?=
Date: Fri, 06 Dec 2024 00:31:25 +0000
Message-ID: <362099.c2521815824@nixpkgs.nixlore.dev>
In-Reply-To: <362099@nixpkgs.nixlore.dev>
References: <362099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362099#issuecomment-2521815824
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just clone the repo, run nix-build -A git-open and ./result/bin/git-open
> 
> To check out PR I usually just use the provided gh command by the GitHub UI.

As an alternative, I personally recommend `git pr`, from [git-extras](https://github.com/tj/git-extras/blob/main/Commands.md#git-pr). I found out about it recently, and it's been really helpful. They also have `git mr` for Gitlab if you ever need it.
