From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Mon, 20 Nov 2023 14:28:47 +0000
Message-ID: <268552.c1819170971@nixpkgs.nixlore.dev>
In-Reply-To: <268552@nixpkgs.nixlore.dev>
References: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552#issuecomment-1819170971
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm terribly sorry, I did that exact thing numerous times before, without it ever exploding in my face like that.

[First time](https://github.com/NixOS/nixpkgs/pull/268676), I was editing the file directly on github, no git-cli involved. Just searched the file in `NixOs/nixpkgs`, clicked edit, made my changes, clicked commit, it would ask me if I'd wanted to fork, said yes, then I'd click "Make PR". Nothing mentioned of a squash/rebase or anything.

In the case of https://github.com/NixOS/nixpkgs/pull/268681, when I was asked to edit & reformat my commit message, I did a `git clone --branch con-f-use-patch-1 --depth 1 git@github.com:con-f-use/nixpkgs.git && cd nixpkgs && git commit --amend && git push origin con-f-use-patch-1 --force`
