From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix python3Packages.cvxpy build; add clarabel dependancy
Date: Sun, 14 Jan 2024 21:41:31 +0000
Message-ID: <280682.c1891080248@nixpkgs.nixlore.dev>
In-Reply-To: <280682@nixpkgs.nixlore.dev>
References: <280682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280682#issuecomment-1891080248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 280682` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages failed to build:
> 12 packages built:

Thx. forgot to mention that failed packages, bambi, fail due to unrelated failure of xarray-einstats
https://hydra.nixos.org/build/246511842
