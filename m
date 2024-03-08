From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.16 -> 1.16.1
Date: Fri, 08 Mar 2024 22:50:00 +0000
Message-ID: <294012.c1986531811@nixpkgs.nixlore.dev>
In-Reply-To: <294012@nixpkgs.nixlore.dev>
References: <294012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294012#issuecomment-1986531811
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, let's close this PR then.

https://github.com/NixOS/nixpkgs/issues/207978 rejected the idea of having an update script in favour of developers' toil around `tarballs.list` conflicts.

For me personally updating packages individually makes it a bit easier to pick `staging` vs `master` and rolling back individual packages with `git revert` when things go wrong. But I can totally understand why nobody wants to maintain the packages individually given the current state. I should stop doing it as well.
