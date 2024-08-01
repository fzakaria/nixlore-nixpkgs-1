From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: fix clang kernel build
Date: Thu, 01 Aug 2024 19:44:00 +0000
Message-ID: <331589.c2263845124@nixpkgs.nixlore.dev>
In-Reply-To: <331589@nixpkgs.nixlore.dev>
References: <331589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331589#issuecomment-2263845124
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested said patch in my flake [by](https://github.com/chaotic-cx/nyx/pull/825/commits/0fa404cfa73ce73023f5c50257612c2cb47a1a30) overriding pahole, it fixed the following issue:

```
  BTFIDS  vmlinux
FAILED: load BTF from vmlinux: Invalid argument
make[2]: *** [../scripts/Makefile.vmlinux:34: vmlinux] Error 255
```
