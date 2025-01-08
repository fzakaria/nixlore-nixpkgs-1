From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking issue with clang++
Date: Wed, 08 Jan 2025 17:10:50 +0000
Message-ID: <371540.c2578194352@nixpkgs.nixlore.dev>
In-Reply-To: <371540@nixpkgs.nixlore.dev>
References: <371540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371540#issuecomment-2578194352
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on llvmPackages_18 instead of llvmPackages (19) and it builds just fine.

I think it might be related to: https://github.com/llvm/llvm-project/pull/115711
