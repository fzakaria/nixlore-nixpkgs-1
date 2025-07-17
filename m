From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Thu, 17 Jul 2025 10:05:50 +0000
Message-ID: <425384.c3083449384@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#issuecomment-3083449384
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425384`
Commit: `078f0f61c328788aabbcb9465cb299eaeefe5dfe`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- postgresql18Packages.omnigres
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 44 packages built:

- open-webui
- open-webui.dist
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_13_jit.dev
- postgresql_14_jit
- postgresql_14_jit.dev
- postgresql_15_jit
- postgresql_15_jit.dev
- postgresql_16_jit
- postgresql_16_jit.dev
- postgresql_jit (postgresql_17_jit)
- postgresql_jit.dev (postgresql_17_jit.dev)
- postgresql_18_jit
- postgresql_18_jit.dev
- private-gpt
- private-gpt.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- postgresql18Packages.omnigres
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 42 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_13_jit.dev
- postgresql_14_jit
- postgresql_14_jit.dev
- postgresql_15_jit
- postgresql_15_jit.dev
- postgresql_16_jit
- postgresql_16_jit.dev
- postgresql_jit (postgresql_17_jit)
- postgresql_jit.dev (postgresql_17_jit.dev)
- postgresql_18_jit
- postgresql_18_jit.dev
- private-gpt
- private-gpt.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.omnigres

  :white_check_mark: 16 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_13_jit.dev
- postgresql_14_jit
- postgresql_14_jit.dev
- postgresql_15_jit
- postgresql_15_jit.dev
- postgresql_16_jit
- postgresql_16_jit.dev
- postgresql_jit (postgresql_17_jit)
- postgresql_jit.dev (postgresql_17_jit.dev)
- postgresql_18_jit
- postgresql_18_jit.dev

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.omnigres

  :white_check_mark: 16 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql_13_jit
- postgresql_13_jit.dev
- postgresql_14_jit
- postgresql_14_jit.dev
- postgresql_15_jit
- postgresql_15_jit.dev
- postgresql_16_jit
- postgresql_16_jit.dev
- postgresql_jit (postgresql_17_jit)
- postgresql_jit.dev (postgresql_17_jit.dev)
- postgresql_18_jit
- postgresql_18_jit.dev

---

Error logs: `x86_64-linux`

postgresql18Packages.omnigres
<pre>creating build/bdist.linux-x86_64/wheel/omni_python
copying build/lib/omni_python/__init__.py -> build/bdist.linux-x86_64/wheel/./omni_python
copying build/lib/omni_python/log.py -> build/bdist.linux-x86_64/wheel/./omni_python
running install_egg_info
Copying src/omni_python.egg-info to build/bdist.linux-x86_64/wheel/./omni_python-0.1.0-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/omni_python-0.1.0.dist-info/WHEEL
creating '/build/source/build/languages/python/omni_python/dist/.tmp-a1oxgeym/omni_python-0.1.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'omni_python/__init__.py'
adding 'omni_python/log.py'
adding 'omni_python-0.1.0.dist-info/METADATA'
adding 'omni_python-0.1.0.dist-info/WHEEL'
adding 'omni_python-0.1.0.dist-info/top_level.txt'
adding 'omni_python-0.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built omni_http-0.1.0.tar.gz and omni_http-0.1.0-py3-none-any.whl
Successfully built omni_python-0.1.0.tar.gz and omni_python-0.1.0-py3-none-any.whl
[ 84%] Built target py_omni_http
[ 84%] Built target py_omni_python
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.omnigres
<pre>[ 91%] Built target omni_polyfill
[ 91%] Linking C shared module omni_yaml--0.1.0.so
[ 91%] Linking C shared module omni_vfs--0.2.1.so
[ 91%] Linking CXX shared module omni_xml--0.1.2.so
[ 93%] Linking C shared module omni_var--0.3.0.so
[ 93%] Built target omni__test_v2
[ 93%] Built target omni_vfs
[ 93%] Built target omni_yaml
[ 93%] Built target omni_var
[ 93%] Built target omni_xml
[ 93%] Linking C shared module omni_types--0.3.4.so
[ 93%] Built target omni_httpc
[ 93%] Linking C shared module omni_seq--0.1.1.so
[ 93%] Built target omni_types
[ 93%] Built target omni_seq
[ 93%] Linking C static library libpcre2-8.a
[ 93%] Built target pcre2-8-static
[ 93%] Linking CXX shared module omni_sqlite--0.1.2.so
[ 93%] Built target omni_sqlite
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `x86_64-darwin`

postgresql18Packages.omnigres
<pre>[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-token.c.o
In file included from /tmp/nix-build-omnigres-0-unstable-2025-06-27.drv-1/source/build/extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c:4:
/tmp/nix-build-omnigres-0-unstable-2025-06-27.drv-1/source/extensions/omni/init.c:88:3: error: incompatible function pointer types assigning to 'ExecutorStart_hook_type' (aka 'bool (*)(struct QueryDesc *, int)') from 'void (QueryDesc *, int)' (aka 'void (struct QueryDesc *, int)') [-Wincompatible-function-pointer-types]
   88 |   save_hook(executor_start, ExecutorStart_hook);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-omnigres-0-unstable-2025-06-27.drv-1/source/extensions/omni/init.c:84:7: note: expanded from macro 'save_hook'
   84 |   OLD = omni_##NAME##_hook
      |       ^ ~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [extensions/omni/CMakeFiles/omni.dir/build.make:79: extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1957: extensions/omni/CMakeFiles/omni.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-types.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utf8.c.o
[  3%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-utils.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/lib/fy-walk.c.o
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

postgresql18Packages.omnigres
<pre>[  5%] Built target inja
[  5%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  5%] Building C object libpgaug/CMakeFiles/libpgaug.dir/libpgaug.c.o
[  5%] Linking C static library liblibpgaug.a
[  5%] Built target libpgaug
[  5%] Building C object extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c.o
In file included from /tmp/nix-build-omnigres-0-unstable-2025-06-27.drv-6/source/build/extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c:4:
/tmp/nix-build-omnigres-0-unstable-2025-06-27.drv-6/source/extensions/omni/init.c:88:3: error: incompatible function pointer types assigning to 'ExecutorStart_hook_type' (aka 'bool (*)(struct QueryDesc *, int)') from 'void (QueryDesc *, int)' (aka 'void (struct QueryDesc *, int)') [-Wincompatible-function-pointer-types]
   88 |   save_hook(executor_start, ExecutorStart_hook);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-omnigres-0-unstable-2025-06-27.drv-6/source/extensions/omni/init.c:84:7: note: expanded from macro 'save_hook'
   84 |   OLD = omni_##NAME##_hook
      |       ^ ~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [extensions/omni/CMakeFiles/omni.dir/build.make:79: extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1957: extensions/omni/CMakeFiles/omni.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  5%] Linking C static library libfyaml.a
[  5%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>

---

just intended as a reference for comparison right now, doing the same build in https://github.com/NixOS/nixpkgs/pull/426048.
