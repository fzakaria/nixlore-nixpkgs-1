From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.bash
Date: Mon, 02 Sep 2024 13:57:41 +0000
Message-ID: <333338.c2324822724@nixpkgs.nixlore.dev>
In-Reply-To: <333338@nixpkgs.nixlore.dev>
References: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338#issuecomment-2324822724
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theoparis Have you made any progress on this problem?

I encountered exactly the same problem when trying to cross-compile numpy for windows.

I tried to apply the [patches from the MSYS2 project](https://github.com/msys2/MSYS2-packages/tree/master/bash), but now it fails with a [different error](https://github.com/matthiasdotsh/nixpkgs/commit/9ea290d973fafd5cf6262b2a0e5080c750f0081b).
