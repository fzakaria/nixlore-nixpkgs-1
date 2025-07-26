From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: 0.13.0 -> 0.14.0
Date: Sat, 26 Jul 2025 08:41:29 +0000
Message-ID: <420405.c3121509623@nixpkgs.nixlore.dev>
In-Reply-To: <420405@nixpkgs.nixlore.dev>
References: <420405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420405#issuecomment-3121509623
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420405`
Commit: `8503714918202285e6d53a63634e6c5ffef8f39e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- spade

  :white_check_mark: 1 package built:

- swim

---

Error logs: `aarch64-darwin`

spade
<pre>            "_log_info", referenced from:
                extism_pdk::memory::Memory::log::hd6075af90e96a24a in libextism_pdk-b79137ae3cf44b41.rlib(extism_pdk-b79137ae3cf44b41.extism_pdk.f8970db3e8c207b9-cgu.0.rcgu.o)
            "_log_trace", referenced from:
                extism_pdk::memory::Memory::log::hd6075af90e96a24a in libextism_pdk-b79137ae3cf44b41.rlib(extism_pdk-b79137ae3cf44b41.extism_pdk.f8970db3e8c207b9-cgu.0.rcgu.o)
            "_log_warn", referenced from:
                extism_pdk::memory::Memory::log::hd6075af90e96a24a in libextism_pdk-b79137ae3cf44b41.rlib(extism_pdk-b79137ae3cf44b41.extism_pdk.f8970db3e8c207b9-cgu.0.rcgu.o)
            "_output_set", referenced from:
                extism_pdk::memory::Memory::set_output::h89ab7e1e92b77e6c in libextism_pdk-b79137ae3cf44b41.rlib(extism_pdk-b79137ae3cf44b41.extism_pdk.f8970db3e8c207b9-cgu.0.rcgu.o)
            "_read_file", referenced from:
                spade_surfer_plugin::host::read_file::he01cb59c99ac76c3 in spade_surfer_plugin.spade_surfer_plugin.54367f0c8d53047e-cgu.06.rcgu.o
            "_store_u64", referenced from:
                extism_pdk::extism::store::h241ffcd3b71188c8 in libextism_pdk-b79137ae3cf44b41.rlib(extism_pdk-b79137ae3cf44b41.extism_pdk.f8970db3e8c207b9-cgu.0.rcgu.o)
            "_store_u8", referenced from:
                extism_pdk::extism::store::h241ffcd3b71188c8 in libextism_pdk-b79137ae3cf44b41.rlib(extism_pdk-b79137ae3cf44b41.extism_pdk.f8970db3e8c207b9-cgu.0.rcgu.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `spade-surfer-plugin` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
