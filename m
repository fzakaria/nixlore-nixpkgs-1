From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: git -> 21.0.0, init 20.1.0-rc1
Date: Wed, 05 Feb 2025 20:06:24 +0000
Message-ID: <378713.c2637917028@nixpkgs.nixlore.dev>
In-Reply-To: <378713@nixpkgs.nixlore.dev>
References: <378713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378713#issuecomment-2637917028
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, see https://github.com/llvm/llvm-project/pull/125922 which fixes the libcxx build on aarch64 (and therefore pkgsLLVM builds with llvmPackages_git).
