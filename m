From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Thu, 09 Nov 2023 02:58:42 +0000
Message-ID: <266172.c1803087121@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1803087121
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the new patch and updated the PR’s title to reflect the change.

Cachix successfully built on both aarch64-darwin and x86_64-darwin with just this patch.
