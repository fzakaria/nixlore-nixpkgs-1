From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 18 does not have flag `-fno-objc-msgsend-selector-stubs`
Date: Sat, 12 Oct 2024 00:54:37 +0000
Message-ID: <343418.c2408276605@nixpkgs.nixlore.dev>
In-Reply-To: <343418@nixpkgs.nixlore.dev>
References: <343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343418#issuecomment-2408276605
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I wasn't sure exactly what you meant. I used `pkgs.clang-18`.

Thank you, it looks like LLVM 18 doesn't have this flag either.
