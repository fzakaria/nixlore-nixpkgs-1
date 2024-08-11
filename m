From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.isNixos
Date: Sun, 11 Aug 2024 10:22:27 +0000
Message-ID: <333977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333977
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**

I am currently rewriting my config file to make it more modular.
I plan to share modules not only with nixos, but also with other linux distributions, darwin, etc., but in doing so, there are some modules that are used or work only on certain platforms.
Basically, we can use `stdenv.isLinux`, etc., but there does not seem to be a good way to do this if we want to use nixos only.
It seems puzzling that there is no way to specify nixos when such parameters are currently available. 

```console
nix-repl> stdenv.hostPlatform
{ aesSupport = false; avx2Support = false; avx512Support = false; avxSupport = false; canExecute = «lambda @ /nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source/lib/systems/default.nix:78:20»; config = "x86_64-unknown-linux-gnu"; darwinArch = "x86_64"; darwinMinVersion = "10.12"; darwinMinVersionVariable = null; darwinPlatform = null; darwinSdkVersion = "10.12"; efiArch = "x64"; emulator = «lambda @ /nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source/lib/systems/default.nix:299:20»; emulatorAvailable = «lambda @ /nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source/lib/systems/default.nix:297:29»; extensions = { ... }; fma4Support = false; fmaSupport = false; gcc = { ... }; hasSharedLibraries = true; is32bit = false; is64bit = true; isAarch = false; isAarch32 = false; isAarch64 = false; isAbiElfv2 = false; isAlpha = false; isAndroid = false; isArmv7 = false; isAvr = false; isBSD = false; isBigEndian = false; isCompatible = «lambda @ /nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source/lib/systems/default.nix:82:22»; isCygwin = false; isDarwin = false; isEfi = true; isElf = true; isFreeBSD = false; isGenode = false; isGhcjs = false; isGnu = true; isILP32 = false; isJavaScript = false; isLinux = true; isLittleEndian = true; isLoongArch64 = false; isM68k = false; isMacOS = false; isMacho = false; isMicroBlaze = false; isMinGW = false; isMips = false; isMips32 = false; isMips64 = false; isMips64n32 = false; isMips64n64 = false; isMmix = false; isMsp430 = false; isMusl = false; isNetBSD = false; isNone = false; isOpenBSD = false; isOr1k = false; isPower = false; isPower64 = false; isRedox = false; isRiscV = false; isRiscV32 = false; isRiscV64 = false; isRx = false; isS390 = false; isS390x = false; isSparc = false; isSparc64 = false; isStatic = false; isSunOS = false; isUClibc = false; isUnix = true; isVc4 = false; isWasi = false; isWasm = false; isWindows = false; isi686 = false; isiOS = false; isx86 = true; isx86_32 = false; isx86_64 = true; libDir = "lib64"; libc = "glibc"; linker = "bfd"; linux-kernel = { ... }; linuxArch = "x86_64"; parsed = { ... }; qemuArch = "x86_64"; rust = { ... }; rustc = { ... }; sse3Support = false; sse4_1Support = false; sse4_2Support = false; sse4_aSupport = false; ssse3Support = false; system = "x86_64-linux"; ubootArch = "x86_64"; uname = { ... }; useAndroidPrebuilt = false; useLLVM = false; useiOSPrebuilt = false; }
```

**Describe the solution you'd like**

If it is not technically difficult, I would like to see this feature implemented.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333977
