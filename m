From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 18 does not have flag `-fno-objc-msgsend-selector-stubs`
Date: Sat, 12 Oct 2024 00:53:19 +0000
Message-ID: <343418.c2408276137@nixpkgs.nixlore.dev>
In-Reply-To: <343418@nixpkgs.nixlore.dev>
References: <343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343418#issuecomment-2408276137
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this flag definitely exist in upstream Clang, as opposed to just in Apple's fork? I can't find any mention of it in my LLVM checkout.

I don't see it in the llvmorg-16.0.6 branch of my LLVM checkout as well. It likely could be a Darwin only flag in their fork?
