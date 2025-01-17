From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Fri, 17 Jan 2025 18:20:07 +0000
Message-ID: <367998.c2598941240@nixpkgs.nixlore.dev>
In-Reply-To: <367998@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#issuecomment-2598941240
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@junjihashimoto In #371032, `haskell.packages.ghc96.hasktorch` works again (though it is incorrectly marked as broken currently). Unfortunately, we got an unlucky timing and don't have `libtorch-ffi-helper >= 2.0.0.1` which would also support GHC 9.8 (which is the new default).
