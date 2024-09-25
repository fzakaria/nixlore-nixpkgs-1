From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Wed, 25 Sep 2024 16:22:24 +0000
Message-ID: <344427.c2374548147@nixpkgs.nixlore.dev>
In-Reply-To: <344427@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#issuecomment-2374548147
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure now, I'm figuring out why.
```
error: builder for '/nix/store/ngjipr3zamk7yqiy9iy67zf56md8fmqa-apotris-4.0.2.drv' failed with exit code 1;
       last 25 log lines:
       > WARNING: Project targets '>=0.60.0' but uses feature introduced in '1.1': meson.options file. Use meson_options.txt instead
       > Project name: Apotris
       > Project version: 4.0.0
       > C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
       > C linker for the host machine: gcc ld.bfd 2.42
       > C++ compiler for the host machine: g++ (gcc 13.3.0 "g++ (GCC) 13.3.0")
       > C++ linker for the host machine: g++ ld.bfd 2.42
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       >
       > Executing subproject general-tools
       >
       > general-tools| Project name: general-tools
       > general-tools| Project version: undefined
       > general-tools| C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
       > general-tools| C linker for the host machine: gcc ld.bfd 2.42
       > general-tools| Build targets in project: 1
       > general-tools| Subproject general-tools finished.
       >
       > Program python3 found: YES (/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3)
       > Program xxd found: NO
       >
       > meson.build:123:10: ERROR: Program 'xxd' not found or not executable
       >
```
