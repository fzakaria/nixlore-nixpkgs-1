From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.1.16 -> 0.1.24
Date: Tue, 08 Jul 2025 22:31:48 +0000
Message-ID: <423638.c3050461187@nixpkgs.nixlore.dev>
In-Reply-To: <423638@nixpkgs.nixlore.dev>
References: <423638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423638#issuecomment-3050461187
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423638`
Commit: `6ff385bbfaec7b06d275a78cb1fc6c318431f48d`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- naja
- naja.dev
- naja.lib

---

Error logs: `aarch64-darwin`

naja
<pre>[ 51%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLInstanceTest0.cpp.o
[ 51%] Linking CXX executable snlDecoratorsTests
[ 51%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLInstanceTest1.cpp.o
[ 52%] Linking CXX static library libnaja_snl_verilog.a
[ 52%] Built target snlDecoratorsTests
[ 52%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLInstanceTest2.cpp.o
[ 52%] Built target naja_snl_verilog
[ 52%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLInstanceSetModelTest.cpp.o
[ 53%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLNetTest.cpp.o
[ 53%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLPathTest0.cpp.o
[ 53%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLPathTest1.cpp.o
[ 54%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLPathTest2.cpp.o
[ 54%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLOccurrenceTest.cpp.o
[ 54%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLParameterTest.cpp.o
[ 54%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLAttributesTest.cpp.o
[ 55%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLMergeAssignsTest.cpp.o
[ 55%] Building CXX object test/nl/snl/kernel/CMakeFiles/snlTests.dir/SNLUtilsTest.cpp.o
[ 55%] Linking CXX executable snlTests
[ 55%] Built target snlTests
make: *** [Makefile:146: all] Error 2</pre>
