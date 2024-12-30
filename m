From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Mon, 30 Dec 2024 18:20:39 +0000
Message-ID: <354279.c2565787779@nixpkgs.nixlore.dev>
In-Reply-To: <354279@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#issuecomment-2565787779
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
catboost> FAILED: catboost/private/libs/functools/CMakeFiles/private-libs-functools.dir/forward_as_const.cpp.o                                         
catboost> /nix/store/xl0vlc2wdchfbq8536zs19pj2r3xdmma-clang-wrapper-19.1.5/bin/clang++ -DARCADIA_BUILD_ROOT=/build/source/build -DARCADIA_ROOT=/build/s
ource -DCATBOOST_OPENSOURCE=yes -I/build/source -I/build/source/build -I/build/source/contrib/libs/linux-headers -I/build/source/contrib/libs/linux-hea
ders/_nf -I/build/source/contrib/libs/cxxsupp/libcxx/include -I/build/source/contrib/libs/cxxsupp/libcxxrt/include -I/build/source/contrib/libs/clang16
-rt/include -I/build/source/contrib/libs/zlib/include -I/build/source/contrib/libs/double-conversion -I/build/source/contrib/libs/libc_compat/include/r
eadpassphrase -I/build/source/contrib/libs/libc_compat/reallocarray -I/build/source/contrib/libs/libc_compat/random -fexceptions   -fno-common   -fcolo
r-diagnostics   -faligned-allocation   -fdebug-default-version=4   -ffunction-sections   -fdata-sections   -Wall   -Wextra   -Wno-parentheses   -Wno-im
plicit-const-int-float-conversion   -Wno-unknown-warning-option   -pipe   -D_THREAD_SAFE   -D_PTHREADS   -D_REENTRANT   -D_LARGEFILE_SOURCE   -D__STDC_
CONSTANT_MACROS   -D__STDC_FORMAT_MACROS   -D__LONG_LONG_SUPPORTED  -D_GNU_SOURCE -DLIBCXX_BUILDING_LIBCXXRT -fuse-init-array -D_FILE_OFFSET_BITS=64  -
m64    -msse2     -msse3     -mssse3         -msse4.1       -msse4.2       -mpopcnt      -mcx16 -D_YNDX_LIBUNWIND_ENABLE_EXCEPTION_BACKTRACE   -Woverlo
aded-virtual   -Wimport-preprocessor-directive-pedantic   -Wno-undefined-var-template   -Wno-return-std-move   -Wno-defaulted-function-deleted   -Wno-p
essimizing-move   -Wno-deprecated-anon-enum-enum-conversion   -Wno-deprecated-enum-enum-conversion   -Wno-deprecated-enum-float-conversion   -Wno-ambig
uous-reversed-operator   -Wno-deprecated-volatile      -DSSE_ENABLED=1     -DSSE3_ENABLED=1     -DSSSE3_ENABLED=1         -DSSE41_ENABLED=1       -DSSE
42_ENABLED=1       -DPOPCNT_ENABLED=1      -DCX16_ENABLED=1 -O3 -DNDEBUG -std=c++20 -fPIC -DLIBCXX_BUILDING_LIBCXXRT -nostdinc++ -D_libunwind_ -MD -MT 
catboost/private/libs/functools/CMakeFiles/private-libs-functools.dir/forward_as_const.cpp.o -MF catboost/private/libs/functools/CMakeFiles/private-lib
s-functools.dir/forward_as_const.cpp.o.d -o catboost/private/libs/functools/CMakeFiles/private-libs-functools.dir/forward_as_const.cpp.o -c /build/sour
ce/catboost/private/libs/functools/forward_as_const.cpp                                                                                                
catboost> In file included from /build/source/catboost/private/libs/functools/forward_as_const.cpp:1:                                                  
catboost> /build/source/catboost/private/libs/functools/forward_as_const.h:107:42: error: a template argument list is expected after a name prefixed by
 the template keyword [-Wmissing-template-arg-list-after-template-kw]                                                                                  
catboost>   107 |                 return TParent::template ForwardSelfAsConst(                                                                         
catboost>       |                                          ^                                                                                           
catboost> 1 error generated. 
```
