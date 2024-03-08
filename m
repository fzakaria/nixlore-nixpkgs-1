From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Fri, 08 Mar 2024 02:30:24 +0000
Message-ID: <292043.c1984938079@nixpkgs.nixlore.dev>
In-Reply-To: <292043@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#issuecomment-1984938079
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merged libcxxabi into libcxx for llvmPackages 12,13,14 as well.  LLVM 9 & 11 are used by 1 package each and should be deleted from nixpkgs so am not going to touch those.

[edit] next commit performs rebase to update tree and fixes eval as one more conditional use of `-l${stdenv.cc.libcxx.cxxabi.libName}` that was added into master needed to be removed.
