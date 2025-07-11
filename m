From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-uml: 0.6.1 -> 0.6.2
Date: Fri, 11 Jul 2025 18:38:15 +0000
Message-ID: <421111.c3063342355@nixpkgs.nixlore.dev>
In-Reply-To: <421111@nixpkgs.nixlore.dev>
References: <421111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421111#issuecomment-3063342355
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421111`
Commit: `8ca9bd93c965df36f65e4a8eb5106ea1c570f7d7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clang-uml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clang-uml

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- clang-uml

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- clang-uml

---

Error logs: `x86_64-darwin`

clang-uml
<pre>[ 27%] Building CXX object src/CMakeFiles/clang-umllib.dir/sequence_diagram/model/participant.cc.o
[ 27%] Building CXX object src/CMakeFiles/clang-umllib.dir/sequence_diagram/visitor/call_expression_context.cc.o
[ 28%] Building CXX object src/CMakeFiles/clang-umllib.dir/sequence_diagram/visitor/translation_unit_visitor.cc.o
[ 28%] Building CXX object src/CMakeFiles/clang-umllib.dir/util/levenshtein.cc.o
[ 28%] Building CXX object src/CMakeFiles/clang-umllib.dir/util/logging.cc.o
[ 29%] Building CXX object src/CMakeFiles/clang-umllib.dir/util/query_driver_output_extractor.cc.o
[ 29%] Building CXX object src/CMakeFiles/clang-umllib.dir/util/thread_pool_executor.cc.o
[ 29%] Building CXX object src/CMakeFiles/clang-umllib.dir/util/util.cc.o
[ 30%] Building CXX object src/CMakeFiles/clang-umllib.dir/version/version.cc.o
[ 30%] Built target clang-umllib
make[2]: *** No rule to make target '/libunwind.dylib', needed by 'tests/test_types'.  Stop.
make[2]: *** Waiting for unfinished jobs....
make[2]: *** No rule to make target '/libunwind.dylib', needed by 'src/clang-uml'.  Stop.
make[2]: *** Waiting for unfinished jobs....
[ 31%] Building CXX object tests/CMakeFiles/test_types.dir/test_types.cc.o
[ 31%] Building CXX object src/CMakeFiles/clang-uml.dir/main.cc.o
make[1]: *** [CMakeFiles/Makefile2:493: tests/CMakeFiles/test_types.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:460: src/CMakeFiles/clang-uml.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

---

@hatch01 are the darwin failures expected? If so, please consider marking the package as broken on that platform.
