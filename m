From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ananicy-cpp
Date: Tue, 24 Dec 2024 14:17:10 +0000
Message-ID: <367925.c2561175494@nixpkgs.nixlore.dev>
In-Reply-To: <367925@nixpkgs.nixlore.dev>
References: <367925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367925#issuecomment-2561175494
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: a template argument list is expected after a name prefixed by the template keyword [-Wmissing-template-arg-list-after-template-kw]

~Looks like an LLVM issue. Compiles fine with llvm_18.~

~Upstream issue: https://github.com/llvm/llvm-project/issues/94049~

~Apparently got fixed with https://github.com/llvm/llvm-project/pull/94204
CC @NixOS/llvm @RossComputerGuy can we cherry-pick this onto llvm_19?~

EDIT: Sorry for the noise, the linked PR is for flang.
