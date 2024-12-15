From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 15 Dec 2024 19:40:55 +0000
Message-ID: <365057.c2544024902@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2544024902
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These new values are more fine grain, useLLVM already conveyed to use the LLVM toolchain. The compiler attribute only switches out the compiler being used. Linker only will change the linker and bintools changes the binary tools. However, toolchain is a more "global" control that changes all the options. This allows for more precise control over the platform's build environment.
