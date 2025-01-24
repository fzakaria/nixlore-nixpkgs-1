From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: nixfmt tree
Date: Fri, 24 Jan 2025 10:24:01 +0000
Message-ID: <376179.c2612180134@nixpkgs.nixlore.dev>
In-Reply-To: <376179@nixpkgs.nixlore.dev>
References: <376179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376179#issuecomment-2612180134
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it may be best just to wait.

An alternate view. Fixing the llvm tree doesn't need to be conditioned on whether the rest of the nixpkgs tree is being fixed. If anything it would surely suit the llvm tree to do it at a time convenient for the llvm tree.

If someone starts a PR now which takes time to land; there is a fair chance it ends up having to be rebased through these changes. This could take up some precious cycles from everyone involved in those reviews.

I percieve that there is (relatively) little in flight right now in the llvm tree. I'd always like to minimize the amount of work that gets invalidated. I would push for landing whatever is in flight (and has a good chance of landing without major changes) now as quickly as we can, then land this.
