From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 2.1.1 -> 3.0.0
Date: Thu, 06 Feb 2025 12:36:30 +0000
Message-ID: <379088.c2639710881@nixpkgs.nixlore.dev>
In-Reply-To: <379088@nixpkgs.nixlore.dev>
References: <379088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379088#issuecomment-2639710881
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
```
error: builder for '/nix/store/pk28w0g050xhs2mllxgw1smib6kib48n-libixion-0.19.0.drv' failed with exit code 1;
       last 25 log lines:
       > checking for inline... inline
       > checking for mode_t... yes
       > checking for size_t... yes
       > checking for working strtod... yes
       > checking size of void *... 8
       > checking for Boost headers version >= 1.36.0... yes
       > checking for Boost's header version... 1_87
       > checking for the toolset name used by Boost for g++ -std=c++17... configure: WARNING: could not figure out which toolset name to use for g++ -std=c++17
       >
       > checking for boost/system/error_code.hpp... yes
       > checking for the Boost system library... yes
       > checking for boost/filesystem/path.hpp... yes
       > checking for the Boost filesystem library... (cached) yes
       > checking pkg-config is at least version 0.9.0... yes
       > checking for mdds-2.1 >= 2.0.99... no
       > configure: error: Package requirements (mdds-2.1 >= 2.0.99) were not met:
       >
       > No package 'mdds-2.1' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MDDS_CFLAGS
       > and MDDS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/pk28w0g050xhs2mllxgw1smib6kib48n-libixion-0.19.0.drv'.
error: 1 dependencies of derivation '/nix/store/pqvy1ii062bhgpzncxr05wacx9a3bmd8-liborcus-0.19.2.drv' failed to build
note: keeping build directory '/tmp/nix-build-libetonyek-0.1.12.drv-0/build'
error: builder for '/nix/store/ri94avf73k02zqb7bmh378gg21wj0ljy-libetonyek-0.1.12.drv' failed with exit code 1;
       last 25 log lines:
       > checking for boost/any.hpp... yes
       > checking for boost/container/deque.hpp... yes
       > checking for boost/cstdint.hpp... yes
       > checking for boost/fusion/adapted/std_pair.hpp... yes
       > checking for boost/fusion/include/adapt_struct.hpp... yes
       > checking for boost/lexical_cast.hpp... yes
       > checking for boost/none.hpp... yes
       > checking for boost/numeric/conversion/cast.hpp... yes
       > checking for boost/optional.hpp... yes
       > checking for boost/spirit/include/phoenix.hpp... yes
       > checking for boost/spirit/include/qi.hpp... yes
       > checking for boost/variant/recursive_variant.hpp... yes
       > checking for boost/variant/variant.hpp... yes
       > checking for glm/glm.hpp... yes
       > checking for mdds-2.1... no
       > configure: error: Package requirements (mdds-2.1) were not met:
       >
       > No package 'mdds-2.1' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MDDS_CFLAGS
       > and MDDS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/ri94avf73k02zqb7bmh378gg21wj0ljy-libetonyek-0.1.12.drv'.
error: 2 dependencies of derivation '/nix/store/2ign30gpwyfkp01zlj6k38vhygsw2xfl-libreoffice-24.8.3.2.drv' failed to build
```
