From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Fri, 16 May 2025 23:20:20 +0000
Message-ID: <405980.c2887832692@nixpkgs.nixlore.dev>
In-Reply-To: <405980@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#issuecomment-2887832692
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ❌ 2 packages failed to build
> 
> That's because two processes can't bind to the same port so you can't build the Python 3.12 and Python 3.13 versions at the same time.

Wait? So there's no network namespace on darwin?
