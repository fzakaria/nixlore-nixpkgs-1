From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemc: build with cmake, expand platforms to unix
Date: Wed, 13 Mar 2024 10:20:39 +0000
Message-ID: <295463.c1994040999@nixpkgs.nixlore.dev>
In-Reply-To: <295463@nixpkgs.nixlore.dev>
References: <295463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295463#issuecomment-1994040999
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `aarch64-darwin` with https://verilator.org/guide/latest/example_sc.html with the following command: 

```console
$ nix run "github:NixOS/nixpkgs?ref=pull/295463/head#verilator" -- --sc --exe -Wall sc_main.cpp our.v -CFLAGS "-std=c++17" --build
$ obj_dir/Vour

        SystemC 2.3.4-Accellera --- Jan  1 1980 00:00:00
        Copyright (c) 1996-2022 by all Contributors,
        ALL RIGHTS RESERVED
Hello World
- our.v:4: Verilog $finish
```
