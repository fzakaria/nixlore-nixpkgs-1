From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Mon, 14 Oct 2024 12:26:13 +0000
Message-ID: <348417.c2411086690@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2411086690
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason we don't use 0.0.18 tag and then apply the patches instead of pointing at the commit?

I first tried version string `0.0.18-e9c1d8` and it failed to compile (the version string is written into `setup.cfg` and then makes it fail to compile). After that, I leave `0.0.18`.

Commits between current master (`e9c1d81`) and 0.0.18 are simply some document change and the patch for kernel 6.11. Manually applying the patch needs several additional lines of nix code, and just gives nearly identical code comparing to current master. I think it might be not worth to make the nix code complex.
