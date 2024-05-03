From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Fri, 03 May 2024 17:17:27 +0000
Message-ID: <307184.r2038671147@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#pullrequestreview-2038671147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

change looks good. my preference is still the diff in https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2080457122 but this works too.

tested linux x64 `nix-build -A tests.cc-wrapper` and also tested the changes work when libcxxrt is used via slight modifications to libcxxrt and libcxx.

also tested `nix-build -A tests.cc-wrapper.llvmTests` on darwin x64 with minor changes to skip llvm16 so to not require building stdenv.

Reviewed-by: ghost <ghost@users.noreply.github.com>
