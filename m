From: "tianyaochou" <tianyaochou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: moarvm
Date: Sun, 19 Nov 2023 22:53:01 +0000
Message-ID: <268596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268596
X-GitHub-Login: tianyaochou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *moarvm*

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/q9860p4xcl0vnvw8y9k04l6sdpr7sq5b-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in .
./tools/build-docs/build-docs-to-html.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/bash"
./tools/jit-dump.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/dynvarcost: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/expr-template-compiler.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/update-submodules.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/compare-oplist-interp-order.sh: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./tools/make-index.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/bash"
./tools/jit-comparify-asm.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/spesh-bisect.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/moarvm.org_releases.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/release.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./tools/jit-bisect.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/tiler-table-generator.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/build/checkout-repos-for-test.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./tools/update-gh-pages.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/bash"
./Configure.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./3rdparty/libtommath/testme.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/bash"
./3rdparty/libtommath/etc/tune_it.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libtommath/helper.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/mc9kndr770nmavzjy3qiynk7pwzgafif-perl-5.38.0/bin/perl"
./3rdparty/libuv/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/ryu/run_benchmark_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/bash"
./3rdparty/libatomicops/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/libatomicops/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/test/makepkg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/test/pack-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/test/run-build.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/test/gen-masm/gen_masm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/portasm/gen-masm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/dyncallback/gen-masm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/dyncall/gen-masm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/lua/bootstrap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/lua/cleanup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/scripts/setenv-sdk-ios.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/scripts/elf-to-psp-eboot.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/scripts/batch-build-psp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/scripts/batch-build-linux.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
./3rdparty/dyncall/buildsys/scripts/batch-build-minix.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/sh"
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/cfbhzh22nja6y2zllwazlwvgkvnvassz-moarvm-2023.09
Welcome to MoarVM!

Configuring native build environment ................... 
Can't exec "which": No such file or directory at ./Configure.pl line 182.
Can't exec "which": No such file or directory at ./Configure.pl line 182.
Can't exec "which": No such file or directory at ./Configure.pl line 182.
    trying to compile a simple C program ............... YES
    probing stdatomic .................................. YES
did not find libzstd; will not use heap snapshot format version 3
Defaulting to mimalloc because you have <stdatomic.h>
OK

    probing whether your compiler thinks that it is gcc  YES
    probing how your compiler does static inline ....... static __inline__
    probing if your compiler offers thread local storage  _Thread_local
    probing if your pow() handles NaN and Inf corner cases  YES
    probing if your log() returns NaN for negative values  YES
    probing if your log10() returns NaN for negative values  YES
    probing if your asin() returns NaN for negative values  YES
    probing if your acos() returns NaN for negative values  YES
    probing if you have isnan .......................... YES
    probing if you have isinf .......................... YES
    probing if you have signbit ........................ YES
    your CPU can read unaligned values for all of int32 int64 num64
    probing the size of pointers ....................... 8
    probing C type support for booleans ................ _Bool
    probing computed goto support ...................... YES
    probing pthread_yield support ...................... NO
    probing pthread_setname_np support (optional) ...... NO
    probing existance of optional malloc_trim() ........ NO
    probing support of rdtscp intrinsic ................ YES

        make: make
     compile: clang -fno-omit-frame-pointer -fno-optimize-sibling-calls -Werror=vla -O3 -DNDEBUG -Wno-logical-op-parentheses -D_DARWIN_USE_64_BIT_INODE=1  -gdwarf-4 -DMVM_HEAPSNAPSHOT_FORMAT=2 -D_GNU_SOURCE
    includes:   -I3rdparty/libuv/include -I3rdparty/libuv/src -I3rdparty/libtommath -I3rdparty/dyncall/dynload -I3rdparty/dyncall/dyncall -I3rdparty/dyncall/dyncallback -I3rdparty/mimalloc/include -I3rdparty/mimalloc/src
        link: clang  -O3 -DNDEBUG -Wl,-rpath,"/@libdir@"
        libs:  -lpthread

  byte order: little endian

Checking perl5 modules ................................. OK
Configuring 3rdparty libs .............................. OK

  3rdparty: 3rdparty/cmp/libcmp.a
            3rdparty/dyncall/dyncall/libdyncall_s.a
            3rdparty/dyncall/dyncallback/libdyncallback_s.a
            3rdparty/dyncall/dynload/libdynload_s.a
            3rdparty/libtommath/libtommath.a
            3rdparty/libuv/libuv.a
            3rdparty/sha1/libsha1.a

Generating src/gen/config.c ............................ OK
Generating src/gen/config.h ............................ OK
Generating Makefile .................................... OK
Generating tools/check.mk .............................. OK
Generating build/mk-moar-pc.pl ......................... OK

Configuration SUCCESS.

Type 'make' to build and 'make help' to see a list of
available make targets.
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/v2s6lw54klm8qvff4209125bhf99yifk-bash-5.2-p15/bin/bash
compiling src/main.o
compiling src/core/callsite.o
compiling src/core/args.o
compiling src/core/exceptions.o
compiling src/core/interp.o
compiling src/core/str_hash_table.o
compiling src/core/fixkey_hash_table.o
compiling src/core/index_hash_table.o
compiling src/core/ptr_hash_table.o
compiling src/core/uni_hash_table.o
compiling src/core/threadcontext.o
compiling src/core/compunit.o
compiling src/core/bytecode.o
compiling src/core/frame.o
compiling src/core/callstack.o
compiling src/core/validation.o
compiling src/core/bytecodedump.o
compiling src/core/threads.o
compiling src/core/ops.o
compiling src/core/hll.o
compiling src/core/loadbytecode.o
compiling src/core/coerce.o
compiling src/core/dll.o
compiling src/core/ext.o
compiling src/core/nativecall.o
compiling src/core/nativecall_dyncall.o
compiling src/core/continuation.o
compiling src/core/intcache.o
compiling src/core/regionalloc.o
compiling src/debug/debugserver.o
compiling src/gen/config.o
compiling src/gc/orchestrate.o
compiling src/gc/allocation.o
compiling src/gc/worklist.o
compiling src/gc/roots.o
compiling src/gc/collect.o
compiling src/gc/gen2.o
compiling src/gc/wb.o
compiling src/gc/objectid.o
compiling src/gc/finalize.o
compiling src/gc/debug.o
compiling src/io/io.o
compiling src/io/eventloop.o
compiling src/io/syncfile.o
compiling src/io/syncsocket.o
compiling src/io/fileops.o
compiling src/io/dirops.o
compiling src/io/procops.o
compiling src/io/timers.o
compiling src/io/filewatchers.o
compiling src/io/signals.o
compiling src/io/asyncsocket.o
compiling src/io/asyncsocketudp.o
compiling src/6model/reprs.o
compiling src/6model/reprconv.o
compiling src/6model/containers.o
compiling src/6model/parametric.o
compiling src/6model/reprs/MVMString.o
compiling src/6model/reprs/VMArray.o
compiling src/6model/reprs/MVMHash.o
compiling src/6model/reprs/MVMCFunction.o
compiling src/6model/reprs/KnowHOWREPR.o
compiling src/6model/reprs/KnowHOWAttributeREPR.o
compiling src/6model/reprs/P6str.o
compiling src/6model/reprs/P6opaque.o
compiling src/6model/reprs/MVMCode.o
compiling src/6model/reprs/MVMOSHandle.o
compiling src/6model/reprs/MVMCompUnit.o
compiling src/6model/reprs/MVMStaticFrame.o
compiling src/6model/reprs/P6int.o
compiling src/6model/reprs/P6num.o
compiling src/6model/reprs/Uninstantiable.o
compiling src/6model/reprs/HashAttrStore.o
compiling src/6model/reprs/MVMThread.o
compiling src/6model/reprs/MVMIter.o
compiling src/6model/reprs/MVMContext.o
compiling src/6model/reprs/SCRef.o
compiling src/6model/reprs/P6bigint.o
compiling src/6model/reprs/NFA.o
compiling src/6model/reprs/MVMException.o
compiling src/6model/reprs/MVMDLLSym.o
compiling src/6model/reprs/MVMContinuation.o
compiling src/6model/reprs/NativeCall.o
compiling src/6model/reprs/CPointer.o
compiling src/6model/reprs/CStr.o
compiling src/6model/reprs/CArray.o
compiling src/6model/reprs/CStruct.o
compiling src/6model/reprs/CUnion.o
compiling src/6model/reprs/ReentrantMutex.o
compiling src/6model/reprs/ConditionVariable.o
compiling src/6model/reprs/Semaphore.o
compiling src/6model/reprs/ConcBlockingQueue.o
compiling src/6model/reprs/MVMAsyncTask.o
compiling src/6model/reprs/MVMNull.o
compiling src/6model/reprs/CPPStruct.o
compiling src/6model/reprs/NativeRef.o
[1msrc/6model/reprs/NativeRef.c:578:116: [0m[0;1;35mwarning: [0m[1mformat specifies type 'long' but the argument has type 'MVMint64' (aka 'long long') [-Wformat][0m
            MVM_exception_throw_adhoc(tc, "Attempting to MVM_nativeref_write_lex_i (%ld) to an unsigned variable", value);
[0;1;32m                                                                                    ~~~                            ^~~~~
[0m[0;32m                                                                                    %lld
[0m[1msrc/6model/reprs/NativeRef.c:602:113: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'MVMuint64' (aka 'unsigned long long') [-Wformat][0m
            MVM_exception_throw_adhoc(tc, "Attempting to MVM_nativeref_write_lex_u (%lu) to a signed variable", value);
[0;1;32m                                                                                    ~~~                         ^~~~~
[0m[0;32m                                                                                    %llu
[0m2 warnings generated.
compiling src/6model/reprs/MultiDimArray.o
compiling src/6model/reprs/Decoder.o
compiling src/6model/reprs/MVMSpeshLog.o
compiling src/6model/reprs/MVMStaticFrameSpesh.o
compiling src/6model/reprs/MVMCapture.o
compiling src/6model/reprs/MVMTracked.o
compiling src/6model/reprs/MVMStat.o
compiling src/6model/6model.o
compiling src/6model/bootstrap.o
compiling src/6model/sc.o
compiling src/6model/serialization.o
compiling src/disp/boot.o
compiling src/disp/registry.o
compiling src/disp/inline_cache.o
compiling src/disp/program.o
compiling src/disp/syscall.o
compiling src/disp/resume.o
compiling src/spesh/dump.o
compiling src/spesh/graph.o
compiling src/spesh/codegen.o
compiling src/spesh/manipulate.o
compiling src/spesh/args.o
compiling src/spesh/usages.o
compiling src/spesh/facts.o
compiling src/spesh/optimize.o
compiling src/spesh/dead_bb_elimination.o
compiling src/spesh/dead_ins_elimination.o
compiling src/spesh/deopt.o
compiling src/spesh/log.o
compiling src/spesh/threshold.o
compiling src/spesh/inline.o
compiling src/spesh/osr.o
compiling src/spesh/lookup.o
compiling src/spesh/iterator.o
compiling src/spesh/worker.o
compiling src/spesh/debug.o
compiling src/spesh/stats.o
compiling src/spesh/plan.o
compiling src/spesh/arg_guard.o
compiling src/spesh/frame_walker.o
compiling src/spesh/pea.o
compiling src/6model/reprs/MVMSpeshCandidate.o
compiling src/spesh/disp.o
compiling src/strings/decode_stream.o
compiling src/strings/ascii.o
compiling src/strings/parse_num.o
compiling src/strings/utf8.o
compiling src/strings/utf8_c8.o
compiling src/strings/nfg.o
compiling src/strings/ops.o
[1msrc/strings/ops.c:2356:13: [0m[0;1;35mwarning: [0m[1mloop not vectorized: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering [-Wpass-failed=transform-warning][0m
            while (spos_l < s->body.num_graphs)
[0;1;32m            ^
[0m1 warning generated.
compiling src/strings/unicode.o
compiling src/strings/normalize.o
compiling src/strings/latin1.o
compiling src/strings/utf16.o
compiling src/strings/windows1252.o
compiling src/strings/shiftjis.o
compiling src/strings/gb2312.o
compiling src/strings/gb18030.o
compiling src/math/bigintops.o
compiling src/profiler/instrument.o
compiling src/profiler/log.o
compiling src/profiler/profile.o
compiling src/profiler/heapsnapshot.o
compiling src/profiler/telemeh.o
compiling src/profiler/configuration.o
compiling src/instrument/crossthreadwrite.o
compiling src/instrument/line_coverage.o
compiling src/platform/sys.o
compiling src/platform/random.o
compiling src/platform/memmem32.o
compiling 3rdparty/freebsd/memmem.o
compiling 3rdparty/ryu/ryu/d2s.o
compiling 3rdparty/mimalloc/src/static.o
In file included from 3rdparty/mimalloc/src/static.c:32:
[1m3rdparty/mimalloc/src/alloc.c:945:36: [0m[0;1;35mwarning: [0m[1mstatic function 'mi_heap_try_new' is used in an inline function with external linkage [-Wstatic-in-inline][0m
  if mi_unlikely(p == NULL) return mi_heap_try_new(heap, size, false);
[0;1;32m                                   ^
[0m[1m3rdparty/mimalloc/src/alloc.c:930:31: [0m[0;1;30mnote: [0m'mi_heap_try_new' declared here[0m
static mi_decl_noinline void* mi_heap_try_new(mi_heap_t* heap, size_t size, bool nothrow ) {
[0;1;32m                              ^
[0m[1m3rdparty/mimalloc/src/alloc.c:957:5: [0m[0;1;35mwarning: [0m[1mstatic function 'mi_try_new_handler' is used in an inline function with external linkage [-Wstatic-in-inline][0m
    mi_try_new_handler(false);  // on overflow we invoke the try_new_handler once to potentially throw std::bad_alloc
[0;1;32m    ^
[0m[1m3rdparty/mimalloc/src/alloc.c:914:13: [0m[0;1;30mnote: [0m'mi_try_new_handler' declared here[0m
static bool mi_try_new_handler(bool nothrow) {
[0;1;32m            ^
[0m2 warnings generated.
compiling src/platform/malloc_trim.o
compiling src/moar.o
compiling src/platform/posix/mmap.o
compiling src/platform/posix/time.o
compiling src/platform/posix/io.o
compiling src/platform/posix/fork.o
compiling src/jit/graph.o
compiling src/jit/label.o
compiling src/jit/compile.o
compiling src/jit/dump.o
Precompiling templates from src/jit/core_templates.expr
compiling src/jit/expr.o
Building tile tables from src/jit/x64/tile_pattern.tile
compiling src/jit/tile.o
compiling src/jit/linear_scan.o
compiling src/jit/interface.o
clang  3rdparty/dynasm/minilua.c -lm -o 3rdparty/dynasm/minilua
preprocessing src/jit/x64/emit.dasc
compiling src/jit/x64/emit.o
compiling src/jit/x64/arch.o
compiling 3rdparty/cmp/cmp.o
linking 3rdparty/cmp/libcmp.a
building dyncall...
Configuration written to Makefile.config
ar: [0;1;35mwarning: [0mcreating libdyncall_s.a
ar: [0;1;35mwarning: [0mcreating libdyncallback_s.a
ar: [0;1;35mwarning: [0mcreating libdynload_s.a
done.
compiling 3rdparty/sha1/sha1.o
linking 3rdparty/sha1/libsha1.a
compiling 3rdparty/libtommath/bn_cutoffs.o
compiling 3rdparty/libtommath/bn_deprecated.o
compiling 3rdparty/libtommath/bn_mp_2expt.o
compiling 3rdparty/libtommath/bn_mp_abs.o
compiling 3rdparty/libtommath/bn_mp_add.o
compiling 3rdparty/libtommath/bn_mp_add_d.o
compiling 3rdparty/libtommath/bn_mp_addmod.o
compiling 3rdparty/libtommath/bn_mp_and.o
compiling 3rdparty/libtommath/bn_mp_clamp.o
compiling 3rdparty/libtommath/bn_mp_clear.o
compiling 3rdparty/libtommath/bn_mp_clear_multi.o
compiling 3rdparty/libtommath/bn_mp_cmp.o
compiling 3rdparty/libtommath/bn_mp_cmp_d.o
compiling 3rdparty/libtommath/bn_mp_cmp_mag.o
compiling 3rdparty/libtommath/bn_mp_cnt_lsb.o
compiling 3rdparty/libtommath/bn_mp_complement.o
compiling 3rdparty/libtommath/bn_mp_copy.o
compiling 3rdparty/libtommath/bn_mp_count_bits.o
compiling 3rdparty/libtommath/bn_mp_decr.o
compiling 3rdparty/libtommath/bn_mp_div.o
compiling 3rdparty/libtommath/bn_mp_div_2.o
compiling 3rdparty/libtommath/bn_mp_div_2d.o
compiling 3rdparty/libtommath/bn_mp_div_3.o
compiling 3rdparty/libtommath/bn_mp_div_d.o
compiling 3rdparty/libtommath/bn_mp_dr_is_modulus.o
compiling 3rdparty/libtommath/bn_mp_dr_reduce.o
compiling 3rdparty/libtommath/bn_mp_dr_setup.o
compiling 3rdparty/libtommath/bn_mp_error_to_string.o
compiling 3rdparty/libtommath/bn_mp_exch.o
compiling 3rdparty/libtommath/bn_mp_expt_u32.o
compiling 3rdparty/libtommath/bn_mp_exptmod.o
compiling 3rdparty/libtommath/bn_mp_exteuclid.o
compiling 3rdparty/libtommath/bn_mp_fread.o
compiling 3rdparty/libtommath/bn_mp_from_sbin.o
compiling 3rdparty/libtommath/bn_mp_from_ubin.o
compiling 3rdparty/libtommath/bn_mp_fwrite.o
compiling 3rdparty/libtommath/bn_mp_gcd.o
compiling 3rdparty/libtommath/bn_mp_get_double.o
compiling 3rdparty/libtommath/bn_mp_get_i32.o
compiling 3rdparty/libtommath/bn_mp_get_i64.o
compiling 3rdparty/libtommath/bn_mp_get_l.o
compiling 3rdparty/libtommath/bn_mp_get_ll.o
compiling 3rdparty/libtommath/bn_mp_get_mag_u32.o
compiling 3rdparty/libtommath/bn_mp_get_mag_u64.o
compiling 3rdparty/libtommath/bn_mp_get_mag_ul.o
compiling 3rdparty/libtommath/bn_mp_get_mag_ull.o
compiling 3rdparty/libtommath/bn_mp_grow.o
compiling 3rdparty/libtommath/bn_mp_incr.o
compiling 3rdparty/libtommath/bn_mp_init.o
compiling 3rdparty/libtommath/bn_mp_init_copy.o
compiling 3rdparty/libtommath/bn_mp_init_i32.o
compiling 3rdparty/libtommath/bn_mp_init_i64.o
compiling 3rdparty/libtommath/bn_mp_init_l.o
compiling 3rdparty/libtommath/bn_mp_init_ll.o
compiling 3rdparty/libtommath/bn_mp_init_multi.o
compiling 3rdparty/libtommath/bn_mp_init_set.o
compiling 3rdparty/libtommath/bn_mp_init_size.o
compiling 3rdparty/libtommath/bn_mp_init_u32.o
compiling 3rdparty/libtommath/bn_mp_init_u64.o
compiling 3rdparty/libtommath/bn_mp_init_ul.o
compiling 3rdparty/libtommath/bn_mp_init_ull.o
compiling 3rdparty/libtommath/bn_mp_invmod.o
compiling 3rdparty/libtommath/bn_mp_is_square.o
compiling 3rdparty/libtommath/bn_mp_iseven.o
compiling 3rdparty/libtommath/bn_mp_isodd.o
compiling 3rdparty/libtommath/bn_mp_kronecker.o
compiling 3rdparty/libtommath/bn_mp_lcm.o
compiling 3rdparty/libtommath/bn_mp_log_u32.o
compiling 3rdparty/libtommath/bn_mp_lshd.o
compiling 3rdparty/libtommath/bn_mp_mod.o
compiling 3rdparty/libtommath/bn_mp_mod_2d.o
compiling 3rdparty/libtommath/bn_mp_mod_d.o
compiling 3rdparty/libtommath/bn_mp_montgomery_calc_normalization.o
compiling 3rdparty/libtommath/bn_mp_montgomery_reduce.o
compiling 3rdparty/libtommath/bn_mp_montgomery_setup.o
compiling 3rdparty/libtommath/bn_mp_mul.o
compiling 3rdparty/libtommath/bn_mp_mul_2.o
compiling 3rdparty/libtommath/bn_mp_mul_2d.o
compiling 3rdparty/libtommath/bn_mp_mul_d.o
compiling 3rdparty/libtommath/bn_mp_mulmod.o
compiling 3rdparty/libtommath/bn_mp_neg.o
compiling 3rdparty/libtommath/bn_mp_or.o
compiling 3rdparty/libtommath/bn_mp_pack.o
compiling 3rdparty/libtommath/bn_mp_pack_count.o
compiling 3rdparty/libtommath/bn_mp_prime_fermat.o
compiling 3rdparty/libtommath/bn_mp_prime_frobenius_underwood.o
compiling 3rdparty/libtommath/bn_mp_prime_is_prime.o
compiling 3rdparty/libtommath/bn_mp_prime_miller_rabin.o
compiling 3rdparty/libtommath/bn_mp_prime_next_prime.o
compiling 3rdparty/libtommath/bn_mp_prime_rabin_miller_trials.o
compiling 3rdparty/libtommath/bn_mp_prime_rand.o
compiling 3rdparty/libtommath/bn_mp_prime_strong_lucas_selfridge.o
compiling 3rdparty/libtommath/bn_mp_radix_size.o
compiling 3rdparty/libtommath/bn_mp_radix_smap.o
compiling 3rdparty/libtommath/bn_mp_rand.o
compiling 3rdparty/libtommath/bn_mp_read_radix.o
compiling 3rdparty/libtommath/bn_mp_reduce.o
compiling 3rdparty/libtommath/bn_mp_reduce_2k.o
compiling 3rdparty/libtommath/bn_mp_reduce_2k_l.o
compiling 3rdparty/libtommath/bn_mp_reduce_2k_setup.o
compiling 3rdparty/libtommath/bn_mp_reduce_2k_setup_l.o
compiling 3rdparty/libtommath/bn_mp_reduce_is_2k.o
compiling 3rdparty/libtommath/bn_mp_reduce_is_2k_l.o
compiling 3rdparty/libtommath/bn_mp_reduce_setup.o
compiling 3rdparty/libtommath/bn_mp_root_u32.o
compiling 3rdparty/libtommath/bn_mp_rshd.o
compiling 3rdparty/libtommath/bn_mp_sbin_size.o
compiling 3rdparty/libtommath/bn_mp_set.o
compiling 3rdparty/libtommath/bn_mp_set_double.o
compiling 3rdparty/libtommath/bn_mp_set_i32.o
compiling 3rdparty/libtommath/bn_mp_set_i64.o
compiling 3rdparty/libtommath/bn_mp_set_l.o
compiling 3rdparty/libtommath/bn_mp_set_ll.o
compiling 3rdparty/libtommath/bn_mp_set_u32.o
compiling 3rdparty/libtommath/bn_mp_set_u64.o
compiling 3rdparty/libtommath/bn_mp_set_ul.o
compiling 3rdparty/libtommath/bn_mp_set_ull.o
compiling 3rdparty/libtommath/bn_mp_shrink.o
compiling 3rdparty/libtommath/bn_mp_signed_rsh.o
compiling 3rdparty/libtommath/bn_mp_sqr.o
compiling 3rdparty/libtommath/bn_mp_sqrmod.o
compiling 3rdparty/libtommath/bn_mp_sqrt.o
compiling 3rdparty/libtommath/bn_mp_sqrtmod_prime.o
compiling 3rdparty/libtommath/bn_mp_sub.o
compiling 3rdparty/libtommath/bn_mp_sub_d.o
compiling 3rdparty/libtommath/bn_mp_submod.o
compiling 3rdparty/libtommath/bn_mp_to_radix.o
compiling 3rdparty/libtommath/bn_mp_to_sbin.o
compiling 3rdparty/libtommath/bn_mp_to_ubin.o
compiling 3rdparty/libtommath/bn_mp_ubin_size.o
compiling 3rdparty/libtommath/bn_mp_unpack.o
compiling 3rdparty/libtommath/bn_mp_xor.o
compiling 3rdparty/libtommath/bn_mp_zero.o
compiling 3rdparty/libtommath/bn_prime_tab.o
compiling 3rdparty/libtommath/bn_s_mp_add.o
compiling 3rdparty/libtommath/bn_s_mp_balance_mul.o
compiling 3rdparty/libtommath/bn_s_mp_exptmod.o
compiling 3rdparty/libtommath/bn_s_mp_exptmod_fast.o
compiling 3rdparty/libtommath/bn_s_mp_get_bit.o
compiling 3rdparty/libtommath/bn_s_mp_invmod_fast.o
compiling 3rdparty/libtommath/bn_s_mp_invmod_slow.o
compiling 3rdparty/libtommath/bn_s_mp_karatsuba_mul.o
compiling 3rdparty/libtommath/bn_s_mp_karatsuba_sqr.o
compiling 3rdparty/libtommath/bn_s_mp_montgomery_reduce_fast.o
compiling 3rdparty/libtommath/bn_s_mp_mul_digs.o
compiling 3rdparty/libtommath/bn_s_mp_mul_digs_fast.o
compiling 3rdparty/libtommath/bn_s_mp_mul_high_digs.o
compiling 3rdparty/libtommath/bn_s_mp_mul_high_digs_fast.o
compiling 3rdparty/libtommath/bn_s_mp_prime_is_divisible.o
compiling 3rdparty/libtommath/bn_s_mp_rand_jenkins.o
compiling 3rdparty/libtommath/bn_s_mp_rand_platform.o
compiling 3rdparty/libtommath/bn_s_mp_reverse.o
compiling 3rdparty/libtommath/bn_s_mp_sqr.o
compiling 3rdparty/libtommath/bn_s_mp_sqr_fast.o
compiling 3rdparty/libtommath/bn_s_mp_sub.o
compiling 3rdparty/libtommath/bn_s_mp_toom_mul.o
compiling 3rdparty/libtommath/bn_s_mp_toom_sqr.o
linking 3rdparty/libtommath/libtommath.a
compiling 3rdparty/libuv/src/unix/darwin.o
compiling 3rdparty/libuv/src/unix/darwin-proctitle.o
compiling 3rdparty/libuv/src/unix/fsevents.o
compiling 3rdparty/libuv/src/unix/kqueue.o
compiling 3rdparty/libuv/src/unix/proctitle.o
compiling 3rdparty/libuv/src/strscpy.o
compiling 3rdparty/libuv/src/strtok.o
compiling 3rdparty/libuv/src/fs-poll.o
compiling 3rdparty/libuv/src/inet.o
compiling 3rdparty/libuv/src/uv-common.o
compiling 3rdparty/libuv/src/version.o
compiling 3rdparty/libuv/src/timer.o
compiling 3rdparty/libuv/src/unix/async.o
compiling 3rdparty/libuv/src/unix/core.o
compiling 3rdparty/libuv/src/unix/dl.o
compiling 3rdparty/libuv/src/unix/fs.o
compiling 3rdparty/libuv/src/unix/getaddrinfo.o
compiling 3rdparty/libuv/src/unix/loop-watcher.o
compiling 3rdparty/libuv/src/unix/loop.o
compiling 3rdparty/libuv/src/unix/pipe.o
compiling 3rdparty/libuv/src/unix/poll.o
compiling 3rdparty/libuv/src/unix/process.o
compiling 3rdparty/libuv/src/unix/signal.o
compiling 3rdparty/libuv/src/unix/stream.o
compiling 3rdparty/libuv/src/unix/tcp.o
compiling 3rdparty/libuv/src/unix/thread.o
compiling 3rdparty/libuv/src/threadpool.o
compiling 3rdparty/libuv/src/unix/tty.o
compiling 3rdparty/libuv/src/unix/udp.o
linking 3rdparty/libuv/libuv.a
linking libmoar.dylib
ld: warning: ignoring file 3rdparty/dyncall/dynload/libdynload_s.a, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x23 0x31 0x2F 0x31 0x32 0x20 0x20 0x20 )
ld: warning: ignoring file 3rdparty/dyncall/dyncallback/libdyncallback_s.a, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x23 0x31 0x2F 0x31 0x32 0x20 0x20 0x20 )
ld: warning: ignoring file 3rdparty/dyncall/dyncall/libdyncall_s.a, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0x21 0x3C 0x61 0x72 0x63 0x68 0x3E 0x0A 0x23 0x31 0x2F 0x31 0x32 0x20 0x20 0x20 )
Undefined symbols for architecture x86_64:
  "_dcArgChar", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgDouble", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgFloat", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgInt", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgLong", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgLongLong", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgPointer", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcArgShort", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallChar", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallDouble", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallFloat", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallInt", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallLong", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallLongLong", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallPointer", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallShort", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcCallVoid", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcFree", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcMode", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcNewCallVM", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcReset", referenced from:
      _MVM_nativecall_invoke in nativecall_dyncall.o
      _MVM_nativecall_dispatch in nativecall_dyncall.o
  "_dcbArgChar", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgDouble", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgFloat", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgInt", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgLong", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgLongLong", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgPointer", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgShort", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgUChar", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgUInt", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgULong", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgULongLong", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbArgUShort", referenced from:
      _callback_handler in nativecall_dyncall.o
  "_dcbNewCallback", referenced from:
      _unmarshal_callback in nativecall_dyncall.o
  "_dlFindSymbol", referenced from:
      _MVM_dll_find_symbol in dll.o
      _MVM_nativecall_setup in nativecall.o
      _MVM_nativecall_global in nativecall.o
  "_dlFreeLibrary", referenced from:
      _MVM_dll_free in dll.o
      _MVM_nativecall_global in nativecall.o
      _MVM_vm_destroy_instance in moar.o
  "_dlLoadLibrary", referenced from:
      _MVM_dll_load in dll.o
      _MVM_nativecall_setup in nativecall.o
      _MVM_nativecall_global in nativecall.o
      _copy_to in NativeCall.o
ld: symbol(s) not found for architecture x86_64
clang-11: [0;1;31merror: [0mlinker command failed with exit code 1 (use -v to see invocation)[0m
make: *** [Makefile:640: libmoar.dylib] Error 1
```
### Additional context

Related: https://github.com/MoarVM/MoarVM/issues/1778

Another issue is that the configuration phase doesn't fail using `nix build nixpkgs#moarvm`, and it fails to link as shown in the log above. But in `nix develop`, the configuration phase will fail.

### Notify maintainers

@thoughtpolice @vrthra @sgo

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(tianyaochou): `""`
 - channels(root): `"nixpkgs-22.05-darwin-22.05-darwin"`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268596
