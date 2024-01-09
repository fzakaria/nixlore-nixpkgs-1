From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.13.0 -> 0.13.1
Date: Tue, 09 Jan 2024 20:11:06 +0000
Message-ID: <279625.c1883710317@nixpkgs.nixlore.dev>
In-Reply-To: <279625@nixpkgs.nixlore.dev>
References: <279625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279625#issuecomment-1883710317
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error is 

```
= note: Undefined symbols for architecture x86_64:
alacritty>             "_NSPasteboardTypeFileURL", referenced from:
alacritty>                 objc::rc::autorelease::autoreleasepool::ha8ebbee24d12f407 in alacritty-b347e2f7b8586748.copypasta-391a6e9e8e7011eb.copypasta.13839ede92835bb1-cgu.0.rcgu.o.rcgu.o
alacritty>           ld: symbol(s) not found for architecture x86_64
alacritty>           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
alacritty>
alacritty>
```
this is rather unexpected on a minor version upgrade. It might be just a matter of updating an sdk version or something. I'll make more tests, but just wanted to post this here first in case someone else already has seen this.
