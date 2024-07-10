From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 01:11:40 +0000
Message-ID: <325909.c2219285296@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#issuecomment-2219285296
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libcxx is failing on 3 tests. I see there's a large ignore tests file... sounds tempting...

```
llvm-libc++-shared.cfg.in :: std/language.support/support.dynamic/hardware_inference_size.compile.pass.cpp
llvm-libc++-shared.cfg.in :: std/language.support/support.dynamic/new.delete/new.delete.array/sized_delete_array14.pass.cpp
llvm-libc++-shared.cfg.in :: std/language.support/support.dynamic/new.delete/new.delete.single/sized_delete14.pass.cpp
```
