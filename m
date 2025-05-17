From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python31{2,3}Packages.pysequoia: 0.1.26 -> 0.1.28
Date: Sat, 17 May 2025 20:38:31 +0000
Message-ID: <407309.c2888574880@nixpkgs.nixlore.dev>
In-Reply-To: <407309@nixpkgs.nixlore.dev>
References: <407309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407309#issuecomment-2888574880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the different commit prefix I used when I forced push now - it makes our CI automatically build the packages for all platforms. See:

https://github.com/NixOS/ofborg#automatic-building

Ideally it would have been documented in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). I'll merge it when CI is green.

Thanks @wiktor-k for pushing this version bump!
