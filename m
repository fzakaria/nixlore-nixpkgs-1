From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Tue, 15 Jul 2025 16:09:27 +0000
Message-ID: <409265.c3074284386@nixpkgs.nixlore.dev>
In-Reply-To: <409265@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#issuecomment-3074284386
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 just published a blog post adjacent to this: https://blog.obsidian.systems/compiler-bootstrapping-in-nixpkgs/

As patch author, my opinion is that given the timescales involved for a proper fix (e.g. llvm/llvm-project#127227), it would be good to unbreak this today in nixpkgs.
