From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: 2023-11-28 -> 2024-03-13
Date: Sat, 23 Mar 2024 22:45:54 +0000
Message-ID: <297614.c2016622489@nixpkgs.nixlore.dev>
In-Reply-To: <297614@nixpkgs.nixlore.dev>
References: <297614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297614#issuecomment-2016622489
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 12 x86_64:

```
clang++  -I/nix/store/q3k0yck17pcnynp9icjj10nr6mxg0wfp-yosys-0.38/share/yosys/include -I/private/tmp/nix-build-yosys-synlig-2024-03-13.drv-0/source/third_party/yosys_mod/ -D_YOSYS_ -DYOSYS_ENABLE_PLUGINS -pthread -I/nix/store/96vql7hrr4bvigis64idfpaj50xiga17-capnproto-1.0.2/include -I/nix/store/r8gdnp73v673lklnh10m5p9k1w7br4a9-s>
/private/tmp/nix-build-yosys-synlig-2024-03-13.drv-0/source/frontends/systemverilog/uhdm_common_frontend.cc:180:9: error: too few arguments to function call, expected 23, have 22
        );
        ^

```
