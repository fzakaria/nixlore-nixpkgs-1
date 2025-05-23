From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kaldi
Date: Fri, 23 May 2025 11:22:59 +0000
Message-ID: <410123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410123
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```bash
nix-build -A kaldi
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ nix-build -A kaldi
this derivation will be built:
  /nix/store/v2b3dvp3w6qgp5fla3ay5s5m0qr4hn91-kaldi-0-unstable-2024-11-29.drv
building '/nix/store/v2b3dvp3w6qgp5fla3ay5s5m0qr4hn91-kaldi-0-unstable-2024-11-29.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/6s0yyqw4fjs2qj4cx9svg1r5g0hn435f-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/share/doc/kaldi -DCMAKE_INSTALL_INFODIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/2ngyalr6fzpyvkh3hwn0bmjcd5pgh60m-kaldi-0-unstable-2024-11-29 -DKALDI_BUILD_TEST=off -DBUILD_SHARED_LIBS=on -DBLAS_LIBRARIES=-lblas -DLAPACK_LIBRARIES=-llapack -DFETCHCONTENT_SOURCE_DIR_OPENFST:PATH=/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source -DKALDI_VERSION=5.5
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Warning (dev) at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1953 (message):
  Calling FetchContent_Populate(openfst) is deprecated, call
  FetchContent_MakeAvailable(openfst) instead.  Policy CMP0169 can be set to
  OLD to allow FetchContent_Populate(openfst) to be called directly for now,
  but the ability to call it with declared details will be removed completely
  in a future version.
Call Stack (most recent call first):
  cmake/third_party/openfst.cmake:12 (FetchContent_Populate)
  CMakeLists.txt:39 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found the following ICU libraries:
--   data (required)
--   i18n (required)
--   io (required)
--   test (required)
--   tu (required)
--   uc (required)
-- Found ICU: /nix/store/dvhx24q4icrig4q1v1lp7kzi3izd5jmb-icu4c-76.1-dev/include (found version "76.1")
-- Could NOT find ZLIB (missing: ZLIB_LIBRARY ZLIB_INCLUDE_DIR)
CMake Deprecation Warning at /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/CMakeLists.txt:15 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/arc-class.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/arciterator-class.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/arcsort.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/arg-packs.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/closure.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/compile-impl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/compile.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/compose.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/concat.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/connect.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/convert.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/decode.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/determinize.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/difference.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/disambiguate.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/draw-impl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/draw.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/encode.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/encodemapper-class.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/epsnormalize.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/equal.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/equivalent.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/fst-class.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/fstscript-decl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/fstscript.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/getters.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/info-impl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/info.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/intersect.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/invert.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/isomorphic.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/map.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/minimize.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/print-impl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/print.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/project.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/prune.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/push.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/randequivalent.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/randgen.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/register.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/relabel.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/replace.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/reverse.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/reweight.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/rmepsilon.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/script-impl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/shortest-distance.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/shortest-path.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/stateiterator-class.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/synchronize.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/text-io.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/topsort.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/union.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/verify.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/script/../include/fst/script/weight-class.h
-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/compile-strings.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/create.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/equal.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/extract.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/far-class.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/far.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/farlib.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/farscript.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/getters.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/info.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/isomorphic.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/print-strings.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/script-impl.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/stlist.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/far/../../include/fst/extensions/far/sttable.h
-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/linear/../../include/fst/extensions/linear/linear-fst-data-builder.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/linear/../../include/fst/extensions/linear/linear-fst-data.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/linear/../../include/fst/extensions/linear/linear-fst.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/linear/../../include/fst/extensions/linear/linearscript.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/linear/../../include/fst/extensions/linear/loglinear-apply.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/linear/../../include/fst/extensions/linear/trie.h
-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/compose.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/expand.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/info.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/mpdt.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/mpdtlib.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/mpdtscript.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/read_write_utils.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/mpdt/../../include/fst/extensions/mpdt/reverse.h
-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/ngram/../../include/fst/extensions/ngram/bitmap-index.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/ngram/../../include/fst/extensions/ngram/ngram-fst.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/ngram/../../include/fst/extensions/ngram/nthbit.h
-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/collection.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/compose.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/expand.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/getters.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/info.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/paren.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/pdt.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/pdtlib.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/pdtscript.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/replace.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/reverse.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/pdt/../../include/fst/extensions/pdt/shortest-path.h
-- /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/special/../../include/fst/extensions/special/phi-fst.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/special/../../include/fst/extensions/special/rho-fst.h;/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/extensions/special/../../include/fst/extensions/special/sigma-fst.h
CMake Warning (dev) at CMakeLists.txt:43 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonInterp: /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python (found version "3.12.10")
-- Running gen_cmake_skeleton.py
/build/source/cmake/gen_cmake_skeleton.py:235: SyntaxWarning: invalid escape sequence '\s'
  libs = re.findall("[^\s\\\\=]+", libs)
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Could not find nvcc, please set CUDAToolkit_ROOT.
CMake Warning (dev) at CMakeLists.txt:189 (find_package):
  Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
  --help-policy CMP0146" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

CUDA_TOOLKIT_ROOT_DIR not found or specified
-- Could NOT find CUDA (missing: CUDA_TOOLKIT_ROOT_DIR CUDA_NVCC_EXECUTABLE CUDA_INCLUDE_DIRS CUDA_CUDART_LIBRARY)
-- KALDI_VERSION set to "5.5"
-- Configuring done (0.6s)
-- Generating done (0.7s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j14 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/compat.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/mapped-file.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/flags.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst-types.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/properties.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/weight.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/symbol-table.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/symbol-table-ops.cc.o
[  0%] Building CXX object _deps/openfst-build/src/lib/CMakeFiles/fst.dir/util.cc.o
In file included from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/symbol-table-ops.h:12,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/lib/symbol-table-ops.cc:5:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h: In member function 'fst::internal::FstImpl<Arc>& fst::internal::FstImpl<Arc>::operator=(const fst::internal::FstImpl<Arc>&)':
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
In file included from /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/memory:78,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:16:
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note: candidate: 'template<class _Up, class _Ep> typename std::enable_if<std::__and_<std::__and_<std::is_convertible<typename std::unique_ptr<_Up, _Ep>::pointer, typename std::__uniq_ptr_impl<_Tp, _Dp>::pointer>, std::__not_<std::is_array<_Up> > >, std::is_assignable<_T2&, _U2&&> >::value, std::unique_ptr<_Tp, _Dp>&>::type std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Up, _Ep>&&) [with _Ep = _Up; _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  425 |         operator=(unique_ptr<_Up, _Ep>&& __u) noexcept
      |         ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note:   template argument deduction/substitution failed:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: note:   mismatched types 'std::unique_ptr<_Tp, _Dp>' and 'fst::SymbolTable*'
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:19: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Tp, _Dp>&&) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                   ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                             ^~~~~~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
  435 |       operator=(nullptr_t) noexcept
      |       ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
  435 |       operator=(nullptr_t) noexcept
      |                 ^~~~~~~~~
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:656:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  656 |     osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note: candidate: 'template<class _Up, class _Ep> typename std::enable_if<std::__and_<std::__and_<std::is_convertible<typename std::unique_ptr<_Up, _Ep>::pointer, typename std::__uniq_ptr_impl<_Tp, _Dp>::pointer>, std::__not_<std::is_array<_Up> > >, std::is_assignable<_T2&, _U2&&> >::value, std::unique_ptr<_Tp, _Dp>&>::type std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Up, _Ep>&&) [with _Ep = _Up; _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  425 |         operator=(unique_ptr<_Up, _Ep>&& __u) noexcept
      |         ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note:   template argument deduction/substitution failed:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:656:59: note:   mismatched types 'std::unique_ptr<_Tp, _Dp>' and 'fst::SymbolTable*'
  656 |     osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:19: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Tp, _Dp>&&) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                   ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                             ^~~~~~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
  435 |       operator=(nullptr_t) noexcept
      |       ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
  435 |       operator=(nullptr_t) noexcept
      |                 ^~~~~~~~~
In file included from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/expanded-fst.h:17,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/mutable-fst.h:21,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/vector-fst.h:16,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/cache.h:17,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/compact-fst.h:19,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/lib/fst-types.cc:4:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h: In member function 'fst::internal::FstImpl<Arc>& fst::internal::FstImpl<Arc>::operator=(const fst::internal::FstImpl<Arc>&)':
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
In file included from /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/memory:78,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/compact-fst.h:12:
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note: candidate: 'template<class _Up, class _Ep> typename std::enable_if<std::__and_<std::__and_<std::is_convertible<typename std::unique_ptr<_Up, _Ep>::pointer, typename std::__uniq_ptr_impl<_Tp, _Dp>::pointer>, std::__not_<std::is_array<_Up> > >, std::is_assignable<_T2&, _U2&&> >::value, std::unique_ptr<_Tp, _Dp>&>::type std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Up, _Ep>&&) [with _Ep = _Up; _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  425 |         operator=(unique_ptr<_Up, _Ep>&& __u) noexcept
      |         ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note:   template argument deduction/substitution failed:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: note:   mismatched types 'std::unique_ptr<_Tp, _Dp>' and 'fst::SymbolTable*'
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:19: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Tp, _Dp>&&) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                   ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                             ^~~~~~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
  435 |       operator=(nullptr_t) noexcept
      |       ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
  435 |       operator=(nullptr_t) noexcept
      |                 ^~~~~~~~~
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:656:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  656 |     osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note: candidate: 'template<class _Up, class _Ep> typename std::enable_if<std::__and_<std::__and_<std::is_convertible<typename std::unique_ptr<_Up, _Ep>::pointer, typename std::__uniq_ptr_impl<_Tp, _Dp>::pointer>, std::__not_<std::is_array<_Up> > >, std::is_assignable<_T2&, _U2&&> >::value, std::unique_ptr<_Tp, _Dp>&>::type std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Up, _Ep>&&) [with _Ep = _Up; _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  425 |         operator=(unique_ptr<_Up, _Ep>&& __u) noexcept
      |         ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note:   template argument deduction/substitution failed:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:656:59: note:   mismatched types 'std::unique_ptr<_Tp, _Dp>' and 'fst::SymbolTable*'
  656 |     osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:19: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Tp, _Dp>&&) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                   ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                             ^~~~~~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
  435 |       operator=(nullptr_t) noexcept
      |       ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
  435 |       operator=(nullptr_t) noexcept
      |                 ^~~~~~~~~
In file included from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/lib/fst.cc:6:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h: In member function 'fst::internal::FstImpl<Arc>& fst::internal::FstImpl<Arc>::operator=(const fst::internal::FstImpl<Arc>&)':
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
In file included from /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/memory:78,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:16:
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note: candidate: 'template<class _Up, class _Ep> typename std::enable_if<std::__and_<std::__and_<std::is_convertible<typename std::unique_ptr<_Up, _Ep>::pointer, typename std::__uniq_ptr_impl<_Tp, _Dp>::pointer>, std::__not_<std::is_array<_Up> > >, std::is_assignable<_T2&, _U2&&> >::value, std::unique_ptr<_Tp, _Dp>&>::type std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Up, _Ep>&&) [with _Ep = _Up; _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  425 |         operator=(unique_ptr<_Up, _Ep>&& __u) noexcept
      |         ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note:   template argument deduction/substitution failed:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: note:   mismatched types 'std::unique_ptr<_Tp, _Dp>' and 'fst::SymbolTable*'
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:19: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Tp, _Dp>&&) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                   ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                             ^~~~~~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
  435 |       operator=(nullptr_t) noexcept
      |       ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
  435 |       operator=(nullptr_t) noexcept
      |                 ^~~~~~~~~
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:656:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  656 |     osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note: candidate: 'template<class _Up, class _Ep> typename std::enable_if<std::__and_<std::__and_<std::is_convertible<typename std::unique_ptr<_Up, _Ep>::pointer, typename std::__uniq_ptr_impl<_Tp, _Dp>::pointer>, std::__not_<std::is_array<_Up> > >, std::is_assignable<_T2&, _U2&&> >::value, std::unique_ptr<_Tp, _Dp>&>::type std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Up, _Ep>&&) [with _Ep = _Up; _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  425 |         operator=(unique_ptr<_Up, _Ep>&& __u) noexcept
      |         ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:425:9: note:   template argument deduction/substitution failed:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:656:59: note:   mismatched types 'std::unique_ptr<_Tp, _Dp>' and 'fst::SymbolTable*'
  656 |     osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:19: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::unique_ptr<_Tp, _Dp>&&) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>]'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                   ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
  409 |       unique_ptr& operator=(unique_ptr&&) = default;
      |                             ^~~~~~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
  435 |       operator=(nullptr_t) noexcept
      |       ^~~~~~~~
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
  435 |       operator=(nullptr_t) noexcept
      |                 ^~~~~~~~~
make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:177: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/symbol-table-ops.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/accumulator.h:20,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/label-reachable.h:16,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/lookahead-matcher.h:20,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/matcher-fst.h:14,
                 from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/lib/fst.cc:12:
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/replace.h: In member function 'bool fst::internal::ReplaceFstImpl<Arc, StateTable, CacheStore>::ComputeArc(const StateTuple&, const Arc&, Arc*, uint32)':
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/replace.h:804:32: warning: expected 'template' keyword before dependent template name []
  804 |     if (arc.olabel == 0 || arc.olabel < *nonterminal_set_.begin() ||
      |                                ^~~~~~
      |                                template
make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:121: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o] Error 1
make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:107: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst-types.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2957: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/v2b3dvp3w6qgp5fla3ay5s5m0qr4hn91-kaldi-0-unstable-2024-11-29.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:409:29: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::unique_ptr<fst::SymbolTable>&&'
       >   409 |       unique_ptr& operator=(unique_ptr&&) = default;
       >       |                             ^~~~~~~~~~~~
       > /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = fst::SymbolTable; _Dp = std::default_delete<fst::SymbolTable>; std::nullptr_t = std::nullptr_t]'
       >   435 |       operator=(nullptr_t) noexcept
       >       |       ^~~~~~~~
       > /nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/unique_ptr.h:435:17: note:   no known conversion for argument 1 from 'fst::SymbolTable*' to 'std::nullptr_t'
       >   435 |       operator=(nullptr_t) noexcept
       >       |                 ^~~~~~~~~
       > make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:177: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/symbol-table-ops.cc.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/accumulator.h:20,
       >                  from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/label-reachable.h:16,
       >                  from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/lookahead-matcher.h:20,
       >                  from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/matcher-fst.h:14,
       >                  from /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/lib/fst.cc:12:
       > /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/replace.h: In member function 'bool fst::internal::ReplaceFstImpl<Arc, StateTable, CacheStore>::ComputeArc(const StateTuple&, const Arc&, Arc*, uint32)':
       > /nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/replace.h:804:32: warning: expected 'template' keyword before dependent template name []
       >   804 |     if (arc.olabel == 0 || arc.olabel < *nonterminal_set_.begin() ||
       >       |                                ^~~~~~
       >       |                                template
       > make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:121: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst.cc.o] Error 1
       > make[2]: *** [_deps/openfst-build/src/lib/CMakeFiles/fst.dir/build.make:107: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/fst-types.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2957: _deps/openfst-build/src/lib/CMakeFiles/fst.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/v2b3dvp3w6qgp5fla3ay5s5m0qr4hn91-kaldi-0-unstable-2024-11-29.drv
```
### Additional context

_No response_

### System metadata
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source
```
### Notify maintainers

@Mic92

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410123
