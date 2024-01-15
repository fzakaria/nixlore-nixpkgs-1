From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: add darwin platforms
Date: Mon, 15 Jan 2024 13:05:10 +0000
Message-ID: <281005.c1892141894@nixpkgs.nixlore.dev>
In-Reply-To: <281005@nixpkgs.nixlore.dev>
References: <281005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281005#issuecomment-1892141894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I don't think that it is necessary.
For instance, [the typst package does not explicitly set `meta.platforms`](https://github.com/NixOS/nixpkgs/blob/a382cd09c265d1951c3ea6c7a1de61d8318b1353/pkgs/by-name/ty/typst/package.nix#L46-L53), but, if you evaluate `pkgs.typst.meta.platforms`, you get
```
nix-repl> typst.meta.platforms
[ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "i686-freebsd13" "x86_64-freebsd13" "x86_64-solaris" "aarch64-linux" "armv6l-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "powerpc64-linux" "powerpc64le-linux" "riscv64-linux" "s390x-linux" "x86_64-linux" "aarch64-netbsd" "armv7l-netbsd" "i686-netbsd" "powerpc-netbsd" "x86_64-netbsd" "i686-openbsd" "x86_64-openbsd" "i686-windows" "x86_64-windows" "armv7a-darwin" "armv5tel-linux" "armv7a-linux" "m68k-linux" "mipsel-linux" "mips64el-linux" "riscv32-linux" "armv6l-netbsd" "x86_64-redox" "wasm32-wasi" ]
```
