From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: 20.5 -> 21.0
Date: Sat, 13 Apr 2024 11:52:37 +0000
Message-ID: <303497.c2053624389@nixpkgs.nixlore.dev>
In-Reply-To: <303497@nixpkgs.nixlore.dev>
References: <303497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303497#issuecomment-2053624389
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why I got an error building `kodi-gbm`, the normal `kodi` build went through successfully.

The error was:
```
kodi> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/mqfjxyl3lb2z68cks1nm89cs0gjqmahj-kodi-21.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found OpenSSL: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib/libcrypto.so (found suitable version "3.0.13", minimum required is "1.1.0")
       > -- Found PCRE: /nix/store/30yd2z3xwgp45ra86hwzy3c1nn4qc6di-pcre-cpp-8.45/lib/libpcre.so
       > -- RapidJSON found. Headers: /nix/store/pvnmvh6gspkniy7313dbg9qa8x9sk94i-rapidjson-1.1.0/include
       > -- Found RapidJSON: /nix/store/pvnmvh6gspkniy7313dbg9qa8x9sk94i-rapidjson-1.1.0/include (found suitable version "1.1.0", minimum required is "1.0.2")
       > -- Found Spdlog: /nix/store/12vngjgab3mjw249ggdwgrcwidci63yx-spdlog-1.13.0/lib/libspdlog.so (found version "1.13.0")
       > -- Found Sqlite3: /nix/store/1w71mlr329lqpjbws9q3hzxvq6zzi5z3-sqlite-3.45.2/lib/libsqlite3.so (found version "3.45.2")
       > -- Found TagLib: /nix/store/r2fz43zv1p785fzy6n6fk5x161s0il0d-taglib-1.13.1/lib/libtag.so (found suitable version "1.13.1", minimum required is "1.9.0")
       > -- Found TinyXML: /nix/store/g7j5fxpslpfl70zj3rxsx3fyhf5nl5r4-tinyxml-2.6.2/lib/libtinyxml.so (found version "2.6.2")
       > -- Found TinyXML2: /nix/store/is42kb23a7jpdhdksfc3c34zpm34sm7r-tinyxml2-10.0.0/lib/libtinyxml2.a (found version "10.0.0")
       > -- Found GBM: /nix/store/bhfs2c58cvgfmr5lh2j3p5032sy0bg11-mesa-24.0.3/lib/libgbm.so (found version "24.0.3")
       > -- Found LibDRM: /nix/store/ixi9ca45786dq510fk6h7crmi9259qcd-libdrm-2.4.120/lib/libdrm.so (found version "2.4.120")
       > -- Found LibInput: /nix/store/5z0h203mbvfmbs9sjv7f7qdikvf45849-libinput-1.25.0/lib/libinput.so (found version "1.25.0")
       > -- Found Xkbcommon: /nix/store/lgd89akyy4q51hf7cml73avxixy4qgan-libxkbcommon-1.5.0/lib/libxkbcommon.so (found version "1.5.0")
       > CMake Error at /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find LibDisplayInfo (missing: LIBDISPLAYINFO_LIBRARY
       >   LIBDISPLAYINFO_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
       >   cmake/modules/FindLibDisplayInfo.cmake:27 (find_package_handle_standard_args)
       >   cmake/scripts/common/Macros.cmake:403 (find_package)
       >   cmake/scripts/common/Macros.cmake:417 (find_package_with_ver)
       >   CMakeLists.txt:261 (core_require_dep)
       >
       >
       > -- Configuring incomplete, errors occurred!

```
