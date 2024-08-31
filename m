From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.0.2 -> 9.1.0
Date: Sat, 31 Aug 2024 15:59:06 +0000
Message-ID: <338598.c2322944294@nixpkgs.nixlore.dev>
In-Reply-To: <338598@nixpkgs.nixlore.dev>
References: <338598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338598#issuecomment-2322944294
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On macos 12 x86_64:
> 
> ```
>  ... qemu-9.1.0-rc4/include/qemu/osdep.h:803:5: error: call to undeclared function 'pthread_jit_write_protect_np'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> pthread_jit_write_protect_np(true);
> ```

@reckenrode suggested I try overriding the SDK, so I've pushed that now (not tested).
