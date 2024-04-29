From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvmPackages*.llvm: Disable checkPhase on powerpc64-linux
Date: Mon, 29 Apr 2024 18:39:22 +0000
Message-ID: <296666.c2083405885@nixpkgs.nixlore.dev>
In-Reply-To: <296666@nixpkgs.nixlore.dev>
References: <296666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296666#issuecomment-2083405885
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this using `pkgs/development/compilers/llvm/*/llvm/default.nix` instead of the common LLVM nix file?

It predates the unification via a common LLVM nix file.

> is staging needed if no tier-1 platforms get changed?

I'd say usually no, but the LLVM packaging structure has changed abit on `staging`, so it prolly makes sense to rebase & retarget to that.
