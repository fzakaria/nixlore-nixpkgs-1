From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minor LLVM improvements
Date: Thu, 08 Aug 2024 18:25:17 +0000
Message-ID: <333146.c2276415457@nixpkgs.nixlore.dev>
In-Reply-To: <333146@nixpkgs.nixlore.dev>
References: <333146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333146#issuecomment-2276415457
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you ought to only recurseIntoAttrs for 16+.

I'm pretty sure many packages still rely on LLVM versions 12 - 15 in Nixpkgs. I think it would be better if we were to make that change once more packages move away to newer versions. Will bring this up with the rest of the LLVM maintainers though.
