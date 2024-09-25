From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Wed, 25 Sep 2024 23:52:10 +0000
Message-ID: <305146.c2375463804@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2375463804
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you clarify to me what the problem is with LLVM 12?

LLVM 12 is pre monorepo, it'll be great to remove the expressions which handle that check. We also have every version of LLVM from 12 to 20 (git) so that's 8. How many LLVM versions do we want to keep around? Do we really need 8 versions or would we eventually keep 20 versions of LLVM by the time LLVM 40 is around and still keep 12 around? It'll be great to remove old version checks as well, makes things more readable. Another reason why LLVM 12 should be removed is because if we remove stuff, it should be done in order of version and 12 is currently the oldest one.
