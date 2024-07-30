From: "Mickael-Roger" <Mickael-Roger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Tue, 30 Jul 2024 19:54:02 +0000
Message-ID: <303651.c2259100268@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2259100268
X-GitHub-Login: Mickael-Roger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I add the same issue.

If you bump the package version to '13.3.rel1', it works for `arm-none-eabi-gdb` but not for `arm-none-eabi-gdb-py`. Because `arm-none-eabi-gdb-py` still relies on python3.8. If you do not use gdb python like with the gef extension, gdb will work. 

The other alternative is to use the gdb package that seems to be built for multiarch by default
