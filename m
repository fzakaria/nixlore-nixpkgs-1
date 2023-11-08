From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: fix cross
Date: Wed, 08 Nov 2023 15:23:41 +0000
Message-ID: <266257.c1802113171@nixpkgs.nixlore.dev>
In-Reply-To: <266257@nixpkgs.nixlore.dev>
References: <266257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266257#issuecomment-1802113171
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failed
```
CMake Error at build/cmake/aom_configure.cmake:192 (message):
  Unable to find assembler and optimizations are enabled.Searched for as.
  Install it, add it to your path, or set the assembler directly by adding
  -DAS_EXECUTABLE=<assembler path> to your CMake command line.To build
  without optimizations, add -DAOM_TARGET_CPU=generic to your cmake command
  line.
Call Stack (most recent call first):
  CMakeLists.txt:66 (include)
  ```
  `pkgsCross.aarch64-multiplatform.libaom` builds on master
