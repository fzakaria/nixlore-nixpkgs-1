From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cmsis-svd: 0.4 -> 0.4-unstable-2024-01-25
Date: Fri, 26 Jul 2024 09:24:49 +0000
Message-ID: <330123.c2252333028@nixpkgs.nixlore.dev>
In-Reply-To: <330123@nixpkgs.nixlore.dev>
References: <330123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330123#issuecomment-2252333028
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the reason you get 0 rebuilds is because commit message is wrong, it should be using `python3Packages.cmsis-svd` attribute
> 
> Interesting, thanks!

ok so i am not sure why there are still no rebuilds, still investigaging, but commit message is more correct, as its what ofborg will use.

you can also use python312Packages.cmsis-svd as its currently default version of python
