From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gates_of_skeldal: init at 0-unstable-2025-05-02
Date: Fri, 02 May 2025 15:25:46 +0000
Message-ID: <403586.c2847484875@nixpkgs.nixlore.dev>
In-Reply-To: <403586@nixpkgs.nixlore.dev>
References: <403586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403586#issuecomment-2847484875
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phodina it fails when building on Darwin, looks like it can't find SteamWorks SDK (?).

```
> !!! compiling without steam and without achievements support
       > !!! To enable steam, set STEAMWORKS_SDK_DIR to correct value
       > CMake Error at platform/CMakeLists.txt:97 (target_compile_definitions):
       >   Cannot specify compile definitions for target "mylib" which is not built by
       >   this project.
       >
       > 
       > -- Building for macOS
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/q54mjqi5r42wng7d71l3pg6i47zwm7d9-gates-of-skeldal-0-unstable-2025-05-02.drv'.
```
