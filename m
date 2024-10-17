From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odinlang project fails to build, reason: ld cannot find <static libraries> no such file or directory.
Date: Thu, 17 Oct 2024 16:39:32 +0000
Message-ID: <338972.c2420017436@nixpkgs.nixlore.dev>
In-Reply-To: <338972@nixpkgs.nixlore.dev>
References: <338972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338972#issuecomment-2420017436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not found a solution.

For the time being, I use [nix-ld](https://github.com/nix-community/nix-ld) to acquire the needed libraries after which I merge LD_LIBRARY_PATH with NIX_LD_LIBRARY_PATH using environment.sessionVariables.
