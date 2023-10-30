From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 03:07:38 +0000
Message-ID: <264084.c1784404973@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784404973
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does not currently work as a regression test because it succeeds on the parent commit of #252061:
> 
> ```shell
> git checkout c236073d10820c7147f89c3dd2dd5de161c79136
> git cherry-pick -n aa06a9c77a5bbc45520875523539c60096c3e7d2
> nix-build -A pkgs.freetube.passthru.tests
> ```
> 
> Looking at the test it makes sense because you'd need to run it on a wayland VM to reproduce the bug and it appears to be X.

fair point !
i'll adjust test so that run against both xorg and wayland
