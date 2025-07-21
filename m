From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 21 Jul 2025 13:30:37 +0000
Message-ID: <424162.c3096804144@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3096804144
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean we also need to test the build. I am sceptical whether llvm-ffi == 21.0 would work (which is available on this branch) since it thinks LLVM 21 is a git version still.

Probably the usage of a warning is too much since it fails CI, but there may be any number of reasons to backpin llvm-ffi.
