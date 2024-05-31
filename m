From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.llvm: remove origin variable
Date: Fri, 31 May 2024 04:44:17 +0000
Message-ID: <316071.c2141223404@nixpkgs.nixlore.dev>
In-Reply-To: <316071@nixpkgs.nixlore.dev>
References: <316071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316071#issuecomment-2141223404
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in this patch there seem to be places that are patching `$ORIGIN` that shouldn't.

I only synced the patch with the one in LLVM 18. I'll remove those and then we can update the LLVM 18 one to kill off `$ORIGIN`.
