From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.riscv-multiplatform: linux-kernel config improvements
Date: Mon, 03 Jun 2024 09:55:52 +0000
Message-ID: <316724.c2144777254@nixpkgs.nixlore.dev>
In-Reply-To: <316724@nixpkgs.nixlore.dev>
References: <316724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316724#issuecomment-2144777254
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `preferBuiltin = true;` mean? Why dropping
```
extraConfig = ''
  SERIAL_OF_PLATFORM y
'';
```
