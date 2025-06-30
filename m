From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: clang++ is not able to compile a simple test program.
Date: Mon, 30 Jun 2025 11:58:05 +0000
Message-ID: <421223.c3018876741@nixpkgs.nixlore.dev>
In-Reply-To: <421223@nixpkgs.nixlore.dev>
References: <421223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421223#issuecomment-3018876741
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a way to make it default to gcc/g++ as it can compile code on my system unlike clang/clang++ ?
or is there a certain package that i need to install ?


here is my nixpkgs related so you can have more context of the issue:

```nix
    flutter #Flutter framework (includes Dart SDK)

    #* Build Systems
    cmake
    ninja
    gnumake
    pkg-config

    #* Static Analysis
    cppcheck

    #* UI Toolkits
    gtk3
    gtk4
    kdePackages.qtbase # Qt runtime
    kdePackages.qttools # Qt development tools (qmake, designer)

    #* IDE Support (Consider these optional based on your IDE)
    qtcreator

    #* Libraries
    eigen
    nlohmann_json
    # (hiPrio boost185) # Consider specific boost modules instead of the whole library

    #* GCC Toolchain (with higher priority to avoid collisions)
    (hiPrio gcc14)

    #* LLVM/Clang Toolchain
    llvmPackages_20.clangWithLibcAndBasicRtAndLibcxx
    llvmPackages_20.clang-tools

```
