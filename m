From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 06:35:55 +0000
Message-ID: <354137.c2461435812@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#issuecomment-2461435812
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please squash specific changes amongst your commits. You can make several commits and use `git rebase -i` to do that. Also, please format your nix files so CI can pass.

Check out git-absorb for this @puffnfresh 
You can `git reset --soft HEAD` and then run it to absorb the changes you already committed
