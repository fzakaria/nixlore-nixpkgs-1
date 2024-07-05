From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 15:26:31 +0000
Message-ID: <324489.c2211066690@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211066690
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's been noticed that libllvm in pkgsLLVM.llvmPackages.llvm is linked to libstdc++ instead of libc++.

Wait, what? :)

If that's the case does it not suggest there is something wrong with pkgsLLVM.stdenv.cc? Is pkgsLLVM meant to have libstdc++ available at all?
