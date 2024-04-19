From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.llvm: actually enable libLLVMGold.so
Date: Fri, 19 Apr 2024 17:36:29 +0000
Message-ID: <285116.c2067013603@nixpkgs.nixlore.dev>
In-Reply-To: <285116@nixpkgs.nixlore.dev>
References: <285116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285116#issuecomment-2067013603
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat (re #287324) We'll probably want to backport this to 23.11 as well then! Without it, LLVM gold in 16 is pretty much not usable.

I don't think we could backport this as the commonification PR wasn't backported. All of those PR's would probably have to be backported and would take quite a bit of time getting them to merge successfully. Aside from that, NixOS 24.05 isn't too far from now so if we want this in 24.05 then we can backport it once that version is out. 24.05 is past the core package lock time.
