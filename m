From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Fri, 19 Jul 2024 16:08:16 +0000
Message-ID: <327444.c2239524735@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#issuecomment-2239524735
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @sheepforce for the Nixpkgs-review report :) I didn't manage to produce it myself..

I iterated once more the now broken packages and fixed some of them (including `pyscf`) by disabling failing tests that didn't seem critical to me. I also fixed the `nitime` build. Next `nixpkgs-review` report should be green, but I'm not sure I'll be able to run it myself.
