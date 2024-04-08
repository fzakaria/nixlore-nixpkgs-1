From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.0.3 -> 24.0.4
Date: Mon, 08 Apr 2024 14:23:34 +0000
Message-ID: <301941.c2042892212@nixpkgs.nixlore.dev>
In-Reply-To: <301941@nixpkgs.nixlore.dev>
References: <301941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301941#issuecomment-2042892212
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Clearly a cross-compilation issue:

```
$ file ./mesa-24.0.4/build/src/nouveau/compiler/libnak_ir_proc.so
./mesa-24.0.4/build/src/nouveau/compiler/libnak_ir_proc.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, with debug_info, not stripped
```
