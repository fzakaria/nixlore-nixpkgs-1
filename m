From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.riscv-multiplatform: linux-kernel config improvements
Date: Mon, 03 Jun 2024 11:34:18 +0000
Message-ID: <316724.c2144966420@nixpkgs.nixlore.dev>
In-Reply-To: <316724@nixpkgs.nixlore.dev>
References: <316724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316724#issuecomment-2144966420
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does `preferBuiltin = true;` mean?

Even if a kconfig option defaults to `y`, if `preferBuiltin` is not set and `m` is available as an option, `m` would be set.


> Why dropping
> ```
> extraConfig = ''
>   SERIAL_OF_PLATFORM y
> '';
> ```

It's part of the `defconfig` since 2018.
