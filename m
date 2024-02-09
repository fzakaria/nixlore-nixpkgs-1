From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.llvm: actually enable libLLVMGold.so
Date: Fri, 09 Feb 2024 09:29:34 +0000
Message-ID: <285116.c1935593254@nixpkgs.nixlore.dev>
In-Reply-To: <285116@nixpkgs.nixlore.dev>
References: <285116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285116#issuecomment-1935593254
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should try it on unstable first, yes. Any use cases that the memory corruption bug affects if it still occurs would fail right now due to a missing libLLVMgold.so, so it should be fine. But never say never.
