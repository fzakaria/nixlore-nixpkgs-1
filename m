From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.llvm: actually enable libLLVMGold.so
Date: Fri, 09 Feb 2024 09:18:03 +0000
Message-ID: <285116.c1935577967@nixpkgs.nixlore.dev>
In-Reply-To: <285116@nixpkgs.nixlore.dev>
References: <285116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285116#issuecomment-1935577967
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat (re #287324) We'll probably want to backport this to 23.11 as well then! Without it, LLVM gold in 16 is pretty much not usable.
