From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libimobiledevice support for Windows
Date: Sat, 13 Jul 2024 05:10:13 +0000
Message-ID: <326700.c2226776406@nixpkgs.nixlore.dev>
In-Reply-To: <326700@nixpkgs.nixlore.dev>
References: <326700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326700#issuecomment-2226776406
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just forced a build in the repl:
```console
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix repl --impure

nix-repl> :l <nixpkgs>
nix-repl> :b pkgsCross.mingwW64.libimobiledevice
```
