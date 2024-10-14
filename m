From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Mon, 14 Oct 2024 16:50:55 +0000
Message-ID: <305146.c2411775874@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2411775874
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/348568, the LLVM 12 specific expression can be removed, so we'd have a single expression for all LLVM versions. Removing an LLVM version would then only get rid of a few conditionals (which I'm confident we can simplify even more) and custom patches. That should ease the pain of carrying around LLVM 12 until we can remove it and GHC 8.10.7-9.2.8 (or we find another solution).
