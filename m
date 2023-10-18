From: "jpraczyk" <jpraczyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espup: Fix darwin build
Date: Wed, 18 Oct 2023 11:01:36 +0000
Message-ID: <261796.c1768211691@nixpkgs.nixlore.dev>
In-Reply-To: <261796@nixpkgs.nixlore.dev>
References: <261796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261796#issuecomment-1768211691
X-GitHub-Login: jpraczyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. But I have no mac to test it.

Builds and runs just fine locally if that helps.
```
nixpkgs/nixos on  fix/espup-darwin-build
❯ ./result/bin/espup update
[2023-10-18T10:18:09Z INFO ] 💽  Updating Espressif Rust ecosystem
[2023-10-18T10:18:09Z INFO ] 💡  Querying GitHub API: 'https://api.github.com/repos/esp-rs/rust-build/releases/latest'
[2023-10-18T10:18:10Z INFO ] 💡  Querying GitHub API: 'https://api.github.com/repos/esp-rs/rust-build/releases'
[2023-10-18T10:18:10Z INFO ] 🔧  Checking Rust installation
[2023-10-18T10:18:13Z INFO ] 🔧  Installing RISC-V targets ('riscv32imc-unknown-none-elf' and 'riscv32imac-unknown-none-elf') for 'nightly' toolchain
[2023-10-18T10:18:13Z WARN ] ⚠️   Previous installation of LLVM exists in: '/Users/jpraczyk/.rustup/toolchains/esp/xtensa-esp32-elf-clang/esp-16.0.0-20230516'. Reusing this installation
[2023-10-18T10:18:13Z WARN ] ⚠️   Previous installation of GCC exists in: '/Users/jpraczyk/.rustup/toolchains/esp/xtensa-esp32-elf/esp-12.2.0_20230208'. Reusing this installation
[2023-10-18T10:18:13Z WARN ] ⚠️   Previous installation of GCC exists in: '/Users/jpraczyk/.rustup/toolchains/esp/xtensa-esp32s3-elf/esp-12.2.0_20230208'. Reusing this installation
[2023-10-18T10:18:13Z WARN ] ⚠️   Previous installation of GCC exists in: '/Users/jpraczyk/.rustup/toolchains/esp/xtensa-esp32s2-elf/esp-12.2.0_20230208'. Reusing this installation
[2023-10-18T10:18:13Z WARN ] ⚠️   Previous installation of GCC exists in: '/Users/jpraczyk/.rustup/toolchains/esp/riscv32-esp-elf/esp-12.2.0_20230208'. Reusing this installation
[2023-10-18T10:18:15Z INFO ] 🔧  Uninstalling Xtensa Rust toolchain
[2023-10-18T10:18:16Z INFO ] 🔧  Installing Xtensa Rust 1.73.0.0 toolchain
[2023-10-18T10:18:16Z INFO ] 📥  Downloading file '/Users/jpraczyk/.rustup/tmp/.tmpxRgTSH/rust.tar.xz' from 'https://github.com/esp-rs/rust-build/releases/download/v1.73.0.0/rust-1.73.0.0-x86_64-apple-darwin.tar.xz'
[2023-10-18T10:20:34Z INFO ] 🔧  Uncompressing tar.xz file to '/Users/jpraczyk/.rustup/tmp/.tmpxRgTSH'
[2023-10-18T10:20:53Z INFO ] 🔧  Installing 'rust' component for Xtensa Rust toolchain
[2023-10-18T10:21:04Z INFO ] 📥  Downloading file '/Users/jpraczyk/.rustup/tmp/.tmpxRgTSH/rust-src.tar.xz' from 'https://github.com/esp-rs/rust-build/releases/download/v1.73.0.0/rust-src-1.73.0.0.tar.xz'
[2023-10-18T10:21:05Z INFO ] 🔧  Uncompressing tar.xz file to '/Users/jpraczyk/.rustup/tmp/.tmpxRgTSH'
[2023-10-18T10:21:06Z INFO ] 🔧  Installing 'rust-src' component for Xtensa Rust toolchain
[2023-10-18T10:23:35Z INFO ] 🔧  Creating export file
[2023-10-18T10:23:35Z WARN ] 💡  Please, set up the environment variables by running: ' /Users/jpraczyk/export-esp.sh'
[2023-10-18T10:23:35Z WARN ] ⚠️   This step must be done every time you open a new terminal
[2023-10-18T10:23:35Z INFO ] ✅  Update successfully completed!
```
