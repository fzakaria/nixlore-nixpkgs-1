From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Thu, 06 Feb 2025 10:17:25 +0000
Message-ID: <330037.c2639396242@nixpkgs.nixlore.dev>
In-Reply-To: <330037@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#issuecomment-2639396242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Good to merge if `nix-build -A tests.rust-hooks` still works.
> 
> `error: attribute 'rust-hooks' in selection path 'tests.rust-hooks' not found`

You need to rebase onto https://github.com/NixOS/nixpkgs/pull/379269
