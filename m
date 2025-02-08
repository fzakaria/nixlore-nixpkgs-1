From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Sat, 08 Feb 2025 21:26:48 +0000
Message-ID: <379996.c2645949597@nixpkgs.nixlore.dev>
In-Reply-To: <379996@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#issuecomment-2645949597
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've proceeded with changing the linkage to point to the `.dll.a` file. I don't think it will affect anything as the only package I can find named libcxxabi in nixpkgs is limited to non-mingw targets anyway. `rocmPackages.llvm.libcxxabi` is the only package by that name I can find.
