From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.scapy
Date: Tue, 16 Apr 2024 05:56:40 +0000
Message-ID: <304452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304452
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python312Packages.scapy*

### Build log

<pre>

============================= test session starts ==============================
platform linux -- Python 3.12.2, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/source
collected 131 items

    - compiler supports AVX2   : yes [2]
    - gcc visibility           : yes [2]
    - sfinae_expr              : yes [2]
    - cxx11_unified_initialization_syntax : yes [2]
    - cxx11_hdr_initializer_list : yes [2]
    - cxx11_hdr_chrono         : yes [2]
    - cxx11_numeric_limits     : yes [2]
    - cxx11_hdr_array          : yes [2]
    - cxx11_hdr_atomic         : yes [2]
    - cxx11_allocator          : yes [2]
    - cxx11_explicit_conversion_operators : yes [2]
    - long double support      : yes [2]
warning: skipping optional Message Passing Interface (MPI) library.
note: to enable MPI support, add "using mpi ;" to user-config.jam.
note: to suppress this message, pass "--without-mpi" to bjam.
note: otherwise, you can safely ignore this message.
    - std::fstream is moveable and swappable : yes [2]
    - Has Large File Support   : yes [2]
    - Has attribute init_priority : yes [2]
    - libbacktrace builds      : no [2]
    - libbacktrace builds      : no [3]
python/tests/bro_test.py ............................................... [ 35%]
    - addr2line builds         : yes [2]
    - WinDbg builds            : no [2]
    - WinDbg builds            : no [3]
    - WinDbgCached builds      : no [2]
    - WinDbgCached builds      : no [3]
    - BOOST_COMP_GNUC >= 4.3.0 : yes [2]
    - BOOST_COMP_GNUC >= 4.3.0 : yes [4]
    - cxx11_hdr_thread         : yes [2]
    - cxx11_hdr_regex          : yes [2]

[1] gcc-12
[2] gcc-12/release/python-3.12/threadapi-pthread/threading-multi/visibility-hidden
[3] gcc-12/release/build-no/python-3.12/threadapi-pthread/threading-multi/visibility-hidden
[4] gcc-12/release/link-static/python-3.12/threadapi-pthread/threading-multi/visibility-hidden

Component configuration:

    - atomic                   : building
    - chrono                   : building
    - container                : building
    - context                  : building
    - contract                 : building
    - coroutine                : building
    - date_time                : building
    - exception                : building
    - fiber                    : building
    - filesystem               : building
    - graph                    : building
    - graph_parallel           : building
    - headers                  : building
    - iostreams                : building
    - json                     : building
    - locale                   : building
    - log                      : building
    - math                     : building
    - mpi                      : building
    - nowide                   : building
    - program_options          : building
    - python                   : building
    - random                   : building
    - regex                    : building
    - serialization            : building
    - stacktrace               : building
    - system                   : building
    - test                     : building
    - thread                   : building
    - timer                    : building
    - type_erasure             : building
    - url                      : building
    - wave                     : building

...patience...
...patience...
...patience...
.....................                                                    [ 51%]
python/tests/compress_test.py ................................           [ 76%]
python/tests/compressor_test.py ........................                 [ 94%]
python/tests/decompress_test.py ...                                      [ 96%]
...patience...
python/tests/decompressor_test.py ....                                   [100%]

============================= 131 passed in 21.44s =============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
...patience...
...patience...
...found 17648 targets...
...updating 1069 targets...
boost-install.generate-cmake-config- bin.v2/libs/regex/build/stage/boost_regex-config.cmake
boost-install.generate-cmake-config-version- bin.v2/libs/regex/build/stage/boost_regex-config-version.cmake
boost-install.generate-cmake-config- bin.v2/libs/filesystem/build/stage/boost_filesystem-config.cmake
gcc.compile.c++ bin.v2/libs/regex/build/gcc-12/release/threading-multi/visibility-hidden/regex_debug.o
gcc.compile.c++ bin.v2/libs/regex/build/gcc-12/release/threading-multi/visibility-hidden/static_mutex.o
boost-install.generate-cmake-config- bin.v2/libs/fiber/build/stage/boost_fiber-config.cmake
gcc.compile.c++ bin.v2/libs/regex/build/gcc-12/release/threading-multi/visibility-hidden/regex.o
boost-install.generate-cmake-config-version- bin.v2/libs/fiber/build/stage/boost_fiber-config-version.cmake
boost-install.generate-cmake-config- bin.v2/libs/graph_parallel/build/stage/boost_graph_parallel-config.cmake
boost-install.generate-cmake-config-version- bin.v2/libs/graph_parallel/build/stage/boost_graph_parallel-config-version.cmake
boost-install.generate-cmake-config- bin.v2/libs/graph/build/stage/boost_graph-config.cmake
shrinking RPATHs of ELF executables and libraries in /nix/store/x87gh5lj4j5rss5hx9r9z3scj4hr4aqq-python3.12-babel-2.12.1-dist
checking for references to /build/ in /nix/store/x87gh5lj4j5rss5hx9r9z3scj4hr4aqq-python3.12-babel-2.12.1-dist...
patching script interpreter paths in /nix/store/x87gh5lj4j5rss5hx9r9z3scj4hr4aqq-python3.12-babel-2.12.1-dist
gcc.compile.c++ bin.v2/libs/atomic/build/gcc-12/release/threading-multi/visibility-hidden/find_address_sse2.o
Rewriting #!/nix/store/rr08366halyb5hap5jwri5043v58k40x-python3-3.12.2/bin/python3.12 to #!/nix/store/rr08366halyb5hap5jwri5043v58k40x-python3-3.12.2
wrapping `/nix/store/4dcrzn43bwvn5cjwbdk45d93p9kc1lac-python3.12-babel-2.12.1/bin/pybabel'...
gcc.compile.c++ bin.v2/libs/atomic/build/gcc-12/release/threading-multi/visibility-hidden/find_address_sse41.o
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 33 seconds
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
gcc.compile.c++ bin.v2/libs/atomic/build/gcc-12/release/threading-multi/visibility-hidden/lock_pool.o
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
gcc.link.dll bin.v2/libs/atomic/build/gcc-12/release/threading-multi/visibility-hidden/libboost_atomic.so.1.81.0
============================= test session starts ==============================
platform linux -- Python 3.12.2, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/Babel-2.12.1
configfile: setup.cfg
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-12/release/threading-multi/visibility-hidden/codecvt_error_category.o
gcc.compile.c++ bin.v2/libs/iostreams/build/gcc-12/release/threading-multi/visibility-hidden/file_descriptor.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/algo/algorithm.o
gcc.compile.c++ bin.v2/libs/iostreams/build/gcc-12/release/threading-multi/visibility-hidden/bzip2.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/barrier.o
gcc.compile.c++ bin.v2/libs/iostreams/build/gcc-12/release/threading-multi/visibility-hidden/mapped_file.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/algo/shared_work.o
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-12/release/threading-multi/visibility-hidden/exception.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/algo/round_robin.o
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-12/release/threading-multi/visibility-hidden/path.o
 [SUCCESS]   common: 227 very long command line
 [SUCCESS]   common: 228 custom_target source
 [SUCCESS]   common: 229 disabler array addition
 [SUCCESS]   common: 230 external project
 [SUCCESS]   common: 231 subdir files
 [SUCCESS]   common: 232 dependency allow_fallback
 [SUCCESS]   common: 233 wrap case
 [SUCCESS]   common: 234 get_file_contents
 [SUCCESS]   common: 235 invalid standard overridden to valid    (c_std=c89)
 [SUCCESS]   common: 236 proper args splitting    (c_args=-DFOO -DBAR)
 [SUCCESS]   common: 237 fstrings
 [SUCCESS]   common: 238 dependency include_type inconsistency
 [SUCCESS]   common: 239 includedir violation
 [SUCCESS]   common: 240 dependency native host == build
 [SUCCESS]   common: 241 set and get variable
 [SUCCESS]   common: 242 custom target feed
 [SUCCESS]   common: 243 escape++
 [SUCCESS]   common: 244 variable scope
 [SUCCESS]   common: 245 custom target index source
 [SUCCESS]   common: 246 dependency fallbacks
 [SUCCESS]   common: 247 deprecated option
 [SUCCESS]   common: 248 install_emptydir
 [SUCCESS]   common: 249 install_symlink
 [SUCCESS]   common: 250 system include dir
 [SUCCESS]   common: 251 add_project_dependencies
 [SUCCESS]   common: 252 install data structured
 [SUCCESS]   common: 253 subproject dependency variables
 [SUCCESS]   common: 254 long output
 [SUCCESS]   common: 255 module warnings
 [SUCCESS]   common: 256 subproject extracted objects
 [SUCCESS]   common: 257 generated header dep
 [SUCCESS]   common: 258 subsubproject inplace
 [SUCCESS]   common: 259 preprocess
 [SUCCESS]   common: 260 declare_dependency objects
 [SUCCESS]   common: 261 testcase clause
 [SUCCESS]   common: 262 generator chain
 [SUCCESS]   common: 263 default_options dict

Running native tests.

 [SUCCESS]   native: 1 trivial
 [SUCCESS]   native: 2 global arg
 [SUCCESS]   native: 3 pipeline
 [SUCCESS]   native: 4 tryrun
 [SUCCESS]   native: 5 install script
 [SUCCESS]   native: 6 add language
 [SUCCESS]   native: 7 selfbuilt custom
 [SUCCESS]   native: 8 external program shebang parsing
 [SUCCESS]   native: 9 override with exe

Running warning-meson tests.

 [SUCCESS]   warning: 1 version for string div
 [SUCCESS]   warning: 2 languages missing native
 [SKIPPED]   warning: 3 fallback consistency
Reason: not run because preconditions were not met
 [SKIPPED]   warning: 4 fallback consistency
Reason: not run because preconditions were not met
 [SKIPPED]   warning: 5 fallback consistency
Reason: not run because preconditions were not met
 [SUCCESS]   warning: 6 list add
 [SUCCESS]   warning: 7 module without unstable
 [SUCCESS]   warning: 8 target with no sources
 [SUCCESS]   warning: 9 meson.options

Running failing-meson tests.

 [SUCCESS]   failing: 1 project not first
 [SUCCESS]   failing: 2 missing file
 [SUCCESS]   failing: 3 missing subdir
 [SUCCESS]   failing: 4 missing meson.build
 [SUCCESS]   failing: 5 misplaced option
 [SUCCESS]   failing: 6 missing incdir
 [SUCCESS]   failing: 7 go to subproject
 [SUCCESS]   failing: 8 recursive
 [SUCCESS]   failing: 9 missing extra file
 [SUCCESS]   failing: 10 out of bounds
 [SUCCESS]   failing: 11 object arithmetic
 [SUCCESS]   failing: 12 string arithmetic
 [SUCCESS]   failing: 13 array arithmetic
 [SUCCESS]   failing: 14 invalid option name
 [SUCCESS]   failing: 15 kwarg before arg
 [SUCCESS]   failing: 16 extract from subproject
 [SUCCESS]   failing: 17 same target
 [SUCCESS]   failing: 18 wrong plusassign
 [SUCCESS]   failing: 19 target clash
 [SUCCESS]   failing: 20 version
 [SUCCESS]   failing: 21 subver
 [SUCCESS]   failing: 22 assert
 [SUCCESS]   failing: 23 rel testdir
 [SUCCESS]   failing: 24 int conversion
 [SUCCESS]   failing: 25 badlang
 [SUCCESS]   failing: 26 output subdir
 [SUCCESS]   failing: 27 noprog use
 [SUCCESS]   failing: 28 no crossprop
 [SUCCESS]   failing: 29 nested ternary
 [SUCCESS]   failing: 30 invalid man extension
 [SUCCESS]   failing: 31 no man extension
 [SUCCESS]   failing: 32 exe static shared
 [SUCCESS]   failing: 33 non-root subproject
 [SUCCESS]   failing: 34 dependency not-required then required
 [SUCCESS]   failing: 35 project argument after target
 [SUCCESS]   failing: 36 pkgconfig dependency impossible conditions
 [SUCCESS]   failing: 37 has function external dependency
 [SUCCESS]   failing: 38 prefix absolute
 [SUCCESS]   failing: 39 kwarg assign
 [SUCCESS]   failing: 40 custom target plainname many inputs
 [SUCCESS]   failing: 41 custom target outputs not matching install_dirs
 [SUCCESS]   failing: 42 project name colon
 [SUCCESS]   failing: 43 abs subdir
 [SUCCESS]   failing: 44 abspath to srcdir
 [SUCCESS]   failing: 45 pkgconfig variables reserved
 [SUCCESS]   failing: 46 pkgconfig variables zero length
 [SUCCESS]   failing: 47 pkgconfig variables zero length value
 [SUCCESS]   failing: 48 pkgconfig variables not key value
 [SUCCESS]   failing: 49 executable comparison
 [SUCCESS]   failing: 50 inconsistent comparison
 [SUCCESS]   failing: 51 slashname
 [SUCCESS]   failing: 52 reserved meson prefix
 [SKIPPED]   failing: 53 wrong shared crate type
Reason: test requires rust compiler
 [SKIPPED]   failing: 54 wrong static crate type
Reason: test requires rust compiler
 [SUCCESS]   failing: 55 or on new line
 [SUCCESS]   failing: 56 link with executable
 [SUCCESS]   failing: 57 assign custom target index
 [SUCCESS]   failing: 58 getoption prefix
 [SUCCESS]   failing: 59 bad option argument
 [SUCCESS]   failing: 60 subproj filegrab
 [SUCCESS]   failing: 61 grab subproj
 [SUCCESS]   failing: 62 grab sibling
 [SUCCESS]   failing: 63 string as link target
 [SUCCESS]   failing: 64 dependency not-found and required
 [SUCCESS]   failing: 65 subproj different versions
 [SKIPPED]   failing: 66 wrong boost module
Reason: test requires boost
 [SUCCESS]   failing: 67 install_data rename bad size
 [SUCCESS]   failing: 68 skip only subdir
 [SUCCESS]   failing: 69 dual override
 [SUCCESS]   failing: 70 override used
 [SUCCESS]   failing: 71 run_command unclean exit
 [SUCCESS]   failing: 72 int literal leading zero
 [SUCCESS]   failing: 73 configuration immutable
 [SKIPPED]   failing: 74 link with shared module on osx
Reason: test only fails on OSX
 [SUCCESS]   failing: 75 non-ascii in ascii encoded configure file
 [SUCCESS]   failing: 76 subproj dependency not-found and required
 [SUCCESS]   failing: 77 unfound run
 [SKIPPED]   failing: 78 framework dependency with version
Reason: test only applicable on darwin
 [SUCCESS]   failing: 79 override exe config
 [SKIPPED]   failing: 80 gl dependency with version
Reason: test only fails on Windows and OSX
 [SUCCESS]   failing: 81 threads dependency with version
 [SKIPPED]   failing: 82 gtest dependency with version
Reason: test requires gtest
 [SKIPPED]   failing: 83 dub library
Reason: test requires D compiler
 [SKIPPED]   failing: 84 dub executable
Reason: test requires D compiler
 [SKIPPED]   failing: 85 dub compiler    (warning_level=1)
Reason: test requires D compiler
 [SUCCESS]   failing: 86 subproj not-found dep
 [SUCCESS]   failing: 87 invalid configure file
 [SUCCESS]   failing: 88 kwarg dupe
 [SUCCESS]   failing: 89 missing pch file
 [SUCCESS]   failing: 90 pch source different folder
 [SUCCESS]   failing: 91 unknown config tool
 [SUCCESS]   failing: 92 custom target install data
 [SUCCESS]   failing: 93 add dict non string key
 [SUCCESS]   failing: 94 add dict duplicate keys
 [SUCCESS]   failing: 95 no host get_external_property
 [SKIPPED]   failing: 96 no native compiler
Reason: test only applicable when cross building.
 [SUCCESS]   failing: 97 subdir parse error
 [SUCCESS]   failing: 98 invalid option file
 [SUCCESS]   failing: 99 no lang
 [SUCCESS]   failing: 100 no glib-compile-resources
 [SUCCESS]   failing: 101 number in combo
 [SUCCESS]   failing: 102 bool in combo
 [SUCCESS]   failing: 103 compiler no lang
 [SUCCESS]   failing: 104 no fallback
 [SUCCESS]   failing: 105 feature require
 [SUCCESS]   failing: 106 feature require.bis
 [SUCCESS]   failing: 107 no build get_external_property
 [SUCCESS]   failing: 108 enter subdir twice
 [SUCCESS]   failing: 109 invalid fstring
 [SUCCESS]   failing: 110 compiler argument checking
 [SUCCESS]   failing: 111 empty fallback
 [SKIPPED]   failing: 112 cmake executable dependency
Reason: not run because preconditions were not met
 [SUCCESS]   failing: 113 allow_fallback with fallback
 [SKIPPED]   failing: 114 nonsensical bindgen
Reason: test requires rust compiler
 [SUCCESS]   failing: 115 run_target in test
 [SUCCESS]   failing: 116 run_target in add_install_script
 [SUCCESS]   failing: 117 pathsep in install_symlink
 [SUCCESS]   failing: 118 subproject version conflict
 [SKIPPED]   failing: 119 structured source empty string
Reason: Rust is required but not found.
 [SKIPPED]   failing: 120 structured_sources conflicts
Reason: Rust is required but not found.
 [SUCCESS]   failing: 121 missing compiler
 [SKIPPED]   failing: 122 cmake subproject error
Reason: not run because preconditions were not met
 [SUCCESS]   failing: 123 pkgconfig not relocatable outside prefix
 [SUCCESS]   failing: 124 subproject sandbox violation    (failmode=not-installed)
 [SUCCESS]   failing: 124 subproject sandbox violation    (failmode=parent-dir)
 [SUCCESS]   failing: 124 subproject sandbox violation    (failmode=root-subdir)
 [SUCCESS]   failing: 125 override and add_project_dependency
 [SUCCESS]   failing: 126 targets before add_project_dependency
 [SUCCESS]   failing: 127 extract from unity
 [SUCCESS]   failing: 128 subproject object as a dependency
 [SKIPPED]   failing: 129 generator host binary
Reason: test requires that build machine cannot run host binaries
 [SUCCESS]   failing: 130 invalid ast
 [SUCCESS]   failing: 131 invalid project function

Running failing-build tests.

 [SUCCESS]   failing build: 1 vala c werror
 [SUCCESS]   failing build: 2 hidden symbol
 [SUCCESS]   failing build: 3 pch disabled
 [SKIPPED]   failing build: 4 cmake subproject isolation
Reason: not run because preconditions were not met
 [SUCCESS]   failing build: 5 failed pickled

Running failing-test tests.

 [SUCCESS]   failing test: 1 trivial
 [SUCCESS]   failing test: 2 signal
 [SUCCESS]   failing test: 3 ambiguous
 [SUCCESS]   failing test: 4 hard error
 [SUCCESS]   failing test: 5 tap tests
 [SUCCESS]   failing test: 6 xpass

Running keyval tests.

 [SUCCESS]   keyval: 1 basic
 [SUCCESS]   keyval: 2 subdir
 [SUCCESS]   keyval: 3 load_config files
 [SUCCESS]   keyval: 4 load_config builddir

Not running platform-osx tests.

 [SKIPPED]   osx: 1 basic
 [SKIPPED]   osx: 2 library versions
 [SKIPPED]   osx: 3 has function xcode8
 [SKIPPED]   osx: 4 framework
 [SKIPPED]   osx: 5 extra frameworks
 [SKIPPED]   osx: 6 multiframework
 [SKIPPED]   osx: 8 pie
 [SKIPPED]   osx: 9 global variable ar

Not running platform-windows tests.

 [SKIPPED]   windows: 1 basic
 [SKIPPED]   windows: 2 winmain
 [SKIPPED]   windows: 3 cpp
 [SKIPPED]   windows: 4 winmaincpp
 [SKIPPED]   windows: 5 resources
 [SKIPPED]   windows: 6 vs module defs
 [SKIPPED]   windows: 7 dll versioning
 [SKIPPED]   windows: 8 find program
 [SKIPPED]   windows: 9 vs module defs generated
 [SKIPPED]   windows: 10 vs module defs generated custom target
 [SKIPPED]   windows: 11 exe implib
 [SKIPPED]   windows: 12 resources with custom targets
 [SKIPPED]   windows: 13 test argument extra paths
 [SKIPPED]   windows: 14 resources with custom target depend_files
 [SKIPPED]   windows: 15 resource scripts with duplicate filenames
 [SKIPPED]   windows: 16 gui app
 [SKIPPED]   windows: 17 msvc ndebug
 [SKIPPED]   windows: 18 msvc charset
 [SKIPPED]   windows: 19 msvc cplusplus define
 [SKIPPED]   windows: 20 vs install static lib with generated obj deps
 [SKIPPED]   windows: 21 masm

Running platform-linux tests.

 [SUCCESS]   linuxlike: 1 pkg-config
 [SUCCESS]   linuxlike: 2 external library
 [SUCCESS]   linuxlike: 3 linker script
 [SUCCESS]   linuxlike: 4 extdep static lib
 [SUCCESS]   linuxlike: 5 dependency versions
 [SUCCESS]   linuxlike: 7 library versions
 [SUCCESS]   linuxlike: 8 subproject library install
 [SUCCESS]   linuxlike: 10 large file support
 [SKIPPED]   linuxlike: 11 runpath rpath ldlibrarypath
Reason: test disabled due to bug #1635.
 [SUCCESS]   linuxlike: 12 subprojects in subprojects
 [SKIPPED]   linuxlike: 13 cmake dependency
Reason: cmake binary not available.
 [SUCCESS]   linuxlike: 15 ld binary

Not running java tests.

 [SKIPPED]   java: 1 basic
 [SKIPPED]   java: 2 subdir
 [SKIPPED]   java: 3 args
 [SKIPPED]   java: 4 inner class
 [SKIPPED]   java: 5 includedirs
 [SKIPPED]   java: 6 codegen
 [SKIPPED]   java: 7 linking
 [SKIPPED]   java: 8 codegen custom target
 [SKIPPED]   java: 9 jni
 [SKIPPED]   java: 10 resources

Not running C# tests.

 [SKIPPED]   csharp: 1 basic
 [SKIPPED]   csharp: 2 library
 [SKIPPED]   csharp: 3 resource
 [SKIPPED]   csharp: 4 external dep

Not running vala tests.

 [SKIPPED]   vala: 1 basic
 [SKIPPED]   vala: 2 multiple files
 [SKIPPED]   vala: 3 dep
 [SKIPPED]   vala: 4 config
 [SKIPPED]   vala: 5 target glib
 [SKIPPED]   vala: 6 static library
 [SKIPPED]   vala: 7 shared library
 [SKIPPED]   vala: 8 generated sources
 [SKIPPED]   vala: 9 gir
 [SKIPPED]   vala: 10 mixed sources
 [SKIPPED]   vala: 11 generated vapi
 [SKIPPED]   vala: 12 custom output
 [SKIPPED]   vala: 13 find library
 [SKIPPED]   vala: 14 target glib version and gresources
 [SKIPPED]   vala: 15 static vapi in source tree
 [SKIPPED]   vala: 16 mixed dependence
 [SKIPPED]   vala: 17 plain consumer
 [SKIPPED]   vala: 18 vapi consumed twice
 [SKIPPED]   vala: 19 genie
 [SKIPPED]   vala: 20 genie multiple mixed sources
 [SKIPPED]   vala: 21 type module
 [SKIPPED]   vala: 22 same target in directories
 [SKIPPED]   vala: 23 thread flags
 [SKIPPED]   vala: 24 export dynamic shared module
 [SKIPPED]   vala: 25 extract_all_objects
 [SKIPPED]   vala: 26 vala and asm

Not running cython tests.

 [SKIPPED]   cython: 1 basic    (cython_language=c)
 [SKIPPED]   cython: 1 basic    (cython_language=cpp)
 [SKIPPED]   cython: 2 generated sources
 [SKIPPED]   cython: 3 cython_args

Not running rust tests.

 [SKIPPED]   rust: 1 basic
 [SKIPPED]   rust: 2 sharedlib
 [SKIPPED]   rust: 3 staticlib
 [SKIPPED]   rust: 4 polyglot
 [SKIPPED]   rust: 5 polyglot static
 [SKIPPED]   rust: 6 named staticlib
 [SKIPPED]   rust: 7 private crate collision
 [SKIPPED]   rust: 8 many files
 [SKIPPED]   rust: 9 unit tests
 [SKIPPED]   rust: 10 language stds
 [SKIPPED]   rust: 11 generated main
 [SKIPPED]   rust: 12 bindgen
 [SKIPPED]   rust: 13 external c dependencies    (static=False method=cmake)
 [SKIPPED]   rust: 13 external c dependencies    (static=False method=pkg-config)
 [SKIPPED]   rust: 13 external c dependencies    (static=False method=system)
 [SKIPPED]   rust: 13 external c dependencies    (static=True method=system)
 [SKIPPED]   rust: 14 external libm    (static=False)
 [SKIPPED]   rust: 14 external libm    (static=True)
 [SKIPPED]   rust: 15 polyglot sharedlib
 [SKIPPED]   rust: 16 internal c dependencies
 [SKIPPED]   rust: 17 staticlib link staticlib
 [SKIPPED]   rust: 18 proc-macro
 [SKIPPED]   rust: 19 structured sources
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=from_buildtype)
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=md)
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=mdd)
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=mt)
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=mtd)
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=none)
 [SKIPPED]   rust: 20 rust and cpp    (b_vscrt=static_from_buildtype)

Not running d tests.

 [SKIPPED]   d: 1 simple
 [SKIPPED]   d: 2 static library
 [SKIPPED]   d: 3 shared library
 [SKIPPED]   d: 4 library versions
 [SKIPPED]   d: 5 mixed
 [SKIPPED]   d: 6 unittest
 [SKIPPED]   d: 7 multilib
 [SKIPPED]   d: 8 has multi arguments
 [SKIPPED]   d: 9 features
 [SKIPPED]   d: 10 d cpp
 [SKIPPED]   d: 11 dub
 [SKIPPED]   d: 12 root include directory
 [SKIPPED]   d: 13 declare dep
 [SKIPPED]   d: 14 dub with deps
 [SKIPPED]   d: 15 compiler run checks
 [SKIPPED]   d: 16 code generation

Not running objective c tests.

 [SKIPPED]   objc: 1 simple
 [SKIPPED]   objc: 2 nsstring
 [SKIPPED]   objc: 3 objc args
 [SKIPPED]   objc: 4 c++ project objc subproject

Not running objective c++ tests.

 [SKIPPED]   objcpp: 1 simple
 [SKIPPED]   objcpp: 2 objc++ args

Not running fortran tests.

 [SKIPPED]   fortran: 1 basic
 [SKIPPED]   fortran: 2 modules
 [SKIPPED]   fortran: 3 module procedure
 [SKIPPED]   fortran: 4 self dependency
 [SKIPPED]   fortran: 5 static
 [SKIPPED]   fortran: 6 dynamic
 [SKIPPED]   fortran: 7 generated
 [SKIPPED]   fortran: 8 module names
 [SKIPPED]   fortran: 9 cpp
 [SKIPPED]   fortran: 10 find library
 [SKIPPED]   fortran: 11 compiles links runs
 [SKIPPED]   fortran: 12 submodule
 [SKIPPED]   fortran: 13 coarray
 [SKIPPED]   fortran: 14 fortran links c
 [SKIPPED]   fortran: 15 include
 [SKIPPED]   fortran: 16 openmp
 [SKIPPED]   fortran: 17 add_languages
 [SKIPPED]   fortran: 18 first_arg
 [SKIPPED]   fortran: 19 fortran_std
 [SKIPPED]   fortran: 20 buildtype
 [SKIPPED]   fortran: 21 install static    (default_library=static)
 [SKIPPED]   fortran: 22 extract_objects
 [SKIPPED]   fortran: 23 preprocess

Not running swift tests.

 [SKIPPED]   swift: 1 exe
 [SKIPPED]   swift: 2 multifile
 [SKIPPED]   swift: 3 library
 [SKIPPED]   swift: 4 generate
 [SKIPPED]   swift: 5 mixed
 [SKIPPED]   swift: 6 modulemap
 [SKIPPED]   swift: 7 modulemap subdir

Not running cuda tests.

 [SKIPPED]   cuda: 1 simple
 [SKIPPED]   cuda: 2 split
 [SKIPPED]   cuda: 3 cudamodule
 [SKIPPED]   cuda: 4 shared
 [SKIPPED]   cuda: 5 threads
 [SKIPPED]   cuda: 6 std
 [SKIPPED]   cuda: 7 static vs runtime
 [SKIPPED]   cuda: 8 release
 [SKIPPED]   cuda: 9 optimize for space
 [SKIPPED]   cuda: 10 cuda dependency
 [SKIPPED]   cuda: 11 cuda dependency (nvcc)
 [SKIPPED]   cuda: 12 cuda dependency (mixed)
 [SKIPPED]   cuda: 13 cuda compiler setting
 [SKIPPED]   cuda: 14 cuda has header symbol
 [SKIPPED]   cuda: 15 sanitizer
 [SKIPPED]   cuda: 16 multistd

Running python3 tests.

 [SUCCESS]   python3: 1 basic
 [SUCCESS]   python3: 2 extmodule
 [SKIPPED]   python3: 3 cython
Reason: Cython3 or Python3 libraries not found, skipping test.
 [SUCCESS]   python3: 4 custom target depends extmodule

Running python tests.

 [SUCCESS]   python: 1 basic
 [SUCCESS]   python: 2 extmodule
 [SKIPPED]   python: 3 cython
Reason: Cython3 not found.
 [SUCCESS]   python: 4 custom target depends extmodule
 [SUCCESS]   python: 5 modules kwarg
 [SUCCESS]   python: 6 failing subproject
 [SUCCESS]   python: 7 install path
 [SUCCESS]   python: 8 different python versions
 [SKIPPED]   python: 8 different python versions    (python=pypy)
Reason: Python not found, skipping test.
 [SKIPPED]   python: 8 different python versions    (python=pypy3)
Reason: Python not found, skipping test.
 [SKIPPED]   python: 8 different python versions    (python=python2)
Reason: Python not found, skipping test.
 [SUCCESS]   python: 8 different python versions    (python=python3)

Not running fpga tests.

 [SKIPPED]   fpga: 1 simple

Running frameworks tests.

 [SKIPPED]   frameworks: 1 boost    (static=false)
Reason: boost not found.
 [SKIPPED]   frameworks: 1 boost    (static=false b_vscrt=md)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 1 boost    (static=false b_vscrt=mdd)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 1 boost    (static=true)
Reason: boost not found.
 [SKIPPED]   frameworks: 1 boost    (static=true b_vscrt=md)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 1 boost    (static=true b_vscrt=mdd)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 1 boost    (static=true b_vscrt=mt)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 1 boost    (static=true b_vscrt=mtd)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 2 gtest
Reason: gtest not installed.
 [SKIPPED]   frameworks: 3 gmock
Reason: gtest not installed.
 [SKIPPED]   frameworks: 4 qt    (method=config-tool)
Reason: qt5 not found.
 [SKIPPED]   frameworks: 4 qt    (method=pkg-config)
Reason: qt5 not found.
 [SKIPPED]   frameworks: 4 qt    (method=qmake)
Reason: qt5 not found.
 [SKIPPED]   frameworks: 5 protocol buffers
Reason: protoc tool and/or protobuf pkg-config dependency not found
 [SKIPPED]   frameworks: 6 gettext    (static=false)
Reason: gettext not found.
 [SKIPPED]   frameworks: 6 gettext    (static=true)
Reason: gettext not found.
 [SKIPPED]   frameworks: 7 gnome
Reason: glib not found.
 [SKIPPED]   frameworks: 8 flex
Reason: flex not found.
 [SUCCESS]   frameworks: 9 wxwidgets
 [SKIPPED]   frameworks: 10 gtk-doc
Reason: gtkdoc not found.
 [SKIPPED]   frameworks: 11 gir subproject
Reason: g-ir-scanner not found.
 [SKIPPED]   frameworks: 12 multiple gir
Reason: g-ir-scanner not found.
 [SKIPPED]   frameworks: 13 yelp
Reason: itstool not found.
 [SKIPPED]   frameworks: 14 doxygen
Reason: doxygen not found.
 [SKIPPED]   frameworks: 15 llvm    (method=cmake link-static=False)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 15 llvm    (method=cmake link-static=True)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 15 llvm    (method=combination link-static=False)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 15 llvm    (method=combination link-static=True)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 15 llvm    (method=config-tool link-static=False)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 15 llvm    (method=config-tool link-static=True)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 16 sdl2    (method=auto)
Reason: sdl2 not found.
 [SKIPPED]   frameworks: 16 sdl2    (method=cmake)
Reason: sdl2 not found.
 [SKIPPED]   frameworks: 16 sdl2    (method=config-tool)
Reason: sdl2 not found.
 [SKIPPED]   frameworks: 16 sdl2    (method=extraframework)
Reason: sdl2 not found.
 [SKIPPED]   frameworks: 16 sdl2    (method=pkg-config)
Reason: sdl2 not found.
 [SKIPPED]   frameworks: 16 sdl2    (method=sdlconfig)
Reason: sdl2 not found.
 [SKIPPED]   frameworks: 17 mpi    (method=auto)
Reason: MPI not found, skipping.
 [SKIPPED]   frameworks: 17 mpi    (method=config-tool)
Reason: MPI not found, skipping.
 [SKIPPED]   frameworks: 17 mpi    (method=pkg-config)
Reason: MPI not found, skipping.
 [SKIPPED]   frameworks: 17 mpi    (method=system)
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 18 vulkan
Reason: vulkan not found.
 [SKIPPED]   frameworks: 19 pcap
Reason: pcap not found.
 [SKIPPED]   frameworks: 20 cups
Reason: cups not found.
 [SKIPPED]   frameworks: 21 libwmf
Reason: libwmf-config not installed
 [SKIPPED]   frameworks: 22 gir link order
Reason: glib not found.
 [SKIPPED]   frameworks: 23 hotdoc
Reason: not run because preconditions were not met
 [SKIPPED]   frameworks: 24 libgcrypt
Reason: libgcrypt-config not installed
 [SKIPPED]   frameworks: 25 hdf5    (method=config-tool)
Reason: HDF5 C library not found.
 [SKIPPED]   frameworks: 25 hdf5    (method=pkg-config)
Reason: HDF5 C library not found.
 [SKIPPED]   frameworks: 26 netcdf
Reason: NetCDF C library not found, skipping NetCDF framework tests.
 [SKIPPED]   frameworks: 27 gpgme
Reason: gpgme-config not installed
 [SKIPPED]   frameworks: 28 gir link order 2
Reason: gobject not found.
 [SKIPPED]   frameworks: 29 blocks
Reason: Only clang on unix-like systems supports the blocks extension.
 [SKIPPED]   frameworks: 30 scalapack
Reason: MPI library not available
 [SKIPPED]   frameworks: 31 curses    (method=config-tool)
Reason: Curses library not found
 [SKIPPED]   frameworks: 31 curses    (method=pkg-config)
Reason: Curses library not found
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-12/release/threading-multi/visibility-hidden/directory.o
 [SKIPPED]   frameworks: 31 curses    (method=system)
Reason: Curses library not found
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/future.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/condition_variable.o
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-12/release/threading-multi/visibility-hidden/operations.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/algo/work_stealing.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/properties.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/fiber.o
 [SUCCESS]   frameworks: 32 boost root
 [SUCCESS]   frameworks: 33 boost split root
 [SKIPPED]   frameworks: 34 gir static lib
Reason: g-ir-scanner not found.
gcc.compile.asm bin.v2/libs/context/build/gcc-12/release/threading-multi/visibility-hidden/asm/make_x86_64_sysv_elf_gas.o
gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/mutex.o
gcc.compile.asm bin.v2/libs/context/build/gcc-12/release/threading-multi/visibility-hidden/asm/jump_x86_64_sysv_elf_gas.o
gcc.compile.asm bin.v2/libs/context/build/gcc-12/release/threading-multi/visibility-hidden/asm/ontop_x86_64_sysv_elf_gas.o
 [SUCCESS]   frameworks: 35 boost symlinks
 [SKIPPED]   frameworks: 36 gtkdoc cpp
Reason: gtkdoc not found.
 [SKIPPED]   frameworks: 37 gir cpp
Reason: gobject-introspection not found.

Running nasm tests.

 [SKIPPED]   nasm: 1 configure file
Reason: nasm not available
 [SKIPPED]   nasm: 2 asm language
Reason: nasm not found
 [SKIPPED]   nasm: 3 nasm only
Reason: nasm not found

Not running wasm tests.

 [SKIPPED]   wasm: 1 basic
 [SKIPPED]   wasm: 2 threads
 [SKIPPED]   wasm: 3 jslib

Not running wayland tests.

 [SKIPPED]   wayland: 1 client
 [SKIPPED]   wayland: 2 core only

Total configuration time: 684.87s
Total build time:         412.46s
Total test time:          27.84s

Mesonlogs of failing tests

======================================= common: 220 fs module ======================================

Failed during: configure
Reason: Generating the build system failed.

(inprocess) $ setup --prefix /usr --libdir lib 'test cases/common/220 fs module' '/build/source/b 6658414896' --backend=ninja
Included file /build/source/b 6658414896/meson-logs/meson-log.txt:
Build started at 2024-04-16T05:50:32.205117
Main binary: /nix/store/rr08366halyb5hap5jwri5043v58k40x-python3-3.12.2/bin/python
Build Options: -Dprefix=/usr -Dlibdir=lib -Dbackend=ninja
Python system: Linux
The Meson build system
Version: 1.2.3
Source dir: /build/source/test cases/common/220 fs module
Build dir: /build/source/b 6658414896
Build type: native build
Project name: fs module test
Project version: undefined
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: x86_64
Host machine cpu: x86_64
Target machine cpu family: x86_64
Target machine cpu: x86_64
Running command: /nix/store/26zdl4pyw5qazppj8if5lm8bjzxlc07l-coreutils-9.3/bin/ln -s -f '/build/source/test cases/common/220 fs module/meson.build' '/build/source/b 6658414896/a_symlink'
--- stdout ---

--- stderr ---

test cases/common/220 fs module/meson.build:42:0: ERROR: Assert failed: as_posix simple

Traceback (most recent call last):
  File "/build/source/run_tests.py", line 315, in run_configure_inprocess
    returncode = mesonmain.run(commandlist, get_meson_script())
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/mesonmain.py", line 285, in run
    return CommandLineParser().run(args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/mesonmain.py", line 196, in run
    return errorhandler(e, command)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/mesonmain.py", line 40, in errorhandler
    raise e
  File "/build/source/mesonbuild/mesonmain.py", line 194, in run
    return options.run_func(options)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/msetup.py", line 358, in run
    app.generate()
  File "/build/source/mesonbuild/msetup.py", line 183, in generate
    return self._generate(env, capture, vslite_ctx)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/msetup.py", line 228, in _generate
    intr.run()
  File "/build/source/mesonbuild/interpreter/interpreter.py", line 3002, in run
    super().run()
  File "/build/source/mesonbuild/interpreterbase/interpreterbase.py", line 164, in run
    self.evaluate_codeblock(self.ast, start=1)
  File "/build/source/mesonbuild/interpreterbase/interpreterbase.py", line 190, in evaluate_codeblock
    raise e
  File "/build/source/mesonbuild/interpreterbase/interpreterbase.py", line 182, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/build/source/mesonbuild/interpreterbase/interpreterbase.py", line 196, in evaluate_statement
    return self.function_call(cur)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/interpreterbase/interpreterbase.py", line 521, in function_call
    res = func(node, func_args, kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/interpreterbase/decorators.py", line 277, in wrapper
    return f(*nargs, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/interpreterbase/decorators.py", line 73, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/mesonbuild/interpreter/interpreter.py", line 752, in func_assert
    raise InterpreterException('Assert failed: ' + message)
mesonbuild.interpreterbase.exceptions.InterpreterException: Assert failed: as_posix simple

Total passed tests:  428
Total failed tests:  1
Total skipped tests: 300

All failures:
  -> common: 220 fs module
boost-install.generate-cmake-config-version- bin.v2/libs/graph/build/stage/boost_graph-config-version.cmake
boost-install.generate-cmake-config-version- bin.v2/libs/filesystem/build/stage/boost_filesystem-config-version.cmake
collected 4900 items / 5 deselected / 4895 selected

gcc.compile.c++ bin.v2/libs/fiber/build/gcc-12/release/threading-multi/visibility-hidden/waker.o
common.copy /build/boost_1_81_0/stage/lib/cmake/boost_fiber-1.81.0/boost_fiber-config.cmake
common.copy /build/boost_1_81_0/stage/lib/cmake/boost_filesystem-1.81.0/boost_filesystem-config-version.cmake
...on 100th target...
common.copy /build/boost_1_81_0/stage/lib/cmake/boost_fiber-1.81.0/boost_fiber-config-version.cmake
common.copy /build/boost_1_81_0/stage/lib/cmake/boost_filesystem-1.81.0/boost_filesystem-config.cmake
gcc.compile.c++ bin.v2/libs/filesystem/build/gcc-12/release/threading-multi/visibility-hidden/portability.o
common.copy /build/boost_1_81_0/stage/lib/cmake/boost_graph-1.81.0/boost_graph-config.cmake
common.copy /build/boost_1_81_0/stage/lib/cmake/boost_graph-1.81.0/boost_graph-config-version.cmake
error: builder for '/nix/store/bgzd8nfxznsan4pa0vaaw1vjysm4vgj3-meson-1.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > mesonbuild.interpreterbase.exceptions.InterpreterException: Assert failed: as_posix simple
       >
       >
       >
       > Total passed tests:  428
       > Total failed tests:  1
       > Total skipped tests: 300
       >
       > All failures:
       >   -> common: 220 fs module
       For full logs, run 'nix log /nix/store/bgzd8nfxznsan4pa0vaaw1vjysm4vgj3-meson-1.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/b663h600j7m9b0vs4c60zdpmrbi8apx2-python3.12-contourpy-1.1.0.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-boost-1.81.0.drv-0/boost_1_81_0': Directory not empty
error: 1 dependencies of derivation '/nix/store/jws9sgyd262jwny8l6n5ivqbnwnlc36w-python3.12-meson-python-0.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9k3cbl8ain2vl34njm18g0rjshv5d369-python3.12-pandas-2.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gd8idkyrhsf14wvxza0c7gx46l30vksf-python3.12-matplotlib-3.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3i59w3ds8b087wsgqapw4g09nj8n69gq-python3.12-pytest-regressions-2.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/msfv0pc9mfxlrfjn283vjaaxn0d7761x-python3.12-scapy-2.5.0.drv' failed to build```
</pre>
</summary>
</details>

### Additional context

Add any other context about the problem here.

### Notify maintainers

@primeos @bjornfor 

<!--
Please @ people who are in the `meta.maintainers` list of the offending package or module.
If in doubt, check `git blame` for whoever last touched something.
-->

### Metadata

  Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.6331.90055d5e616b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"agenix, home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304452
