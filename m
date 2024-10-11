From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 18 does not have flag `-fno-objc-msgsend-selector-stubs`
Date: Fri, 11 Oct 2024 01:21:01 +0000
Message-ID: <343418.c2406343905@nixpkgs.nixlore.dev>
In-Reply-To: <343418@nixpkgs.nixlore.dev>
References: <343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343418#issuecomment-2406343905
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't find the list for clang-18 in particular

@NixOS/llvm 

> Steps to reproduce the behavior:
> 
>     1. Run `clang++ -fno-objc-msgsend-selector-stubs`

Which clang derivation did you use?
