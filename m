From: "botnk" <botnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] shader-slang: 2025.8.1 -> 2025.12.1
Date: Sat, 14 Jun 2025 20:29:18 +0000
Message-ID: <416790.c2973151879@nixpkgs.nixlore.dev>
In-Reply-To: <416790@nixpkgs.nixlore.dev>
References: <416790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416790#issuecomment-2973151879
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build failed. Leaving this PR as a draft for now. Push commits to this branch and mark as "ready for review" once the build issues have been resolved.

Abbreviated log:
```
> nix-build -A shader-slang
...
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/4mr0s6qzhqcl0mjri7309wl9q9llp26k-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/6fn4h0zavqq8kb0rw6gvkkfrrm3ikvmv-1-find-packages.patch
       > patching file CMakeLists.txt
       > Hunk #2 succeeded at 377 (offset -11 lines).
       > patching file external/CMakeLists.txt
       > Hunk #1 FAILED at 117.
       > Hunk #2 succeeded at 148 (offset 10 lines).
       > Hunk #3 succeeded at 167 (offset 10 lines).
       > 1 out of 3 hunks FAILED -- saving rejects to file external/CMakeLists.txt.rej
       For full logs, run:
         nix log /nix/store/c3zffy7z8zmhpqh2hp2yyy5pv80m30db-shader-slang-2025.10.4.drv
```
Complete build log
```
> nix-build -A shader-slang
this derivation will be built:
  /nix/store/c3zffy7z8zmhpqh2hp2yyy5pv80m30db-shader-slang-2025.10.4.drv
these 23 paths will be fetched (22.91 MiB download, 119.15 MiB unpacked):
  /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6
  /nix/store/xcvj6pb5s4as0ar3nr4r03q0s5wiwwk5-curl-8.13.0
  /nix/store/md2xby1crkqali9yg9gjaqjqkjvis4vb-find-xml-catalogs-hook
  /nix/store/454vbl0gbp5skfwrsyjis40m84r9p483-glslang-15.3.0
  /nix/store/kslcdqgk54xjaxmd0zr0scajsl001nrs-glslang-15.3.0-bin
  /nix/store/2flicyi5im9hxsv3nqaawqmcc29x9bng-glslang-15.3.0-dev
  /nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12
  /nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev
  /nix/store/psjc7gv2314bxncywpvsg76gvbk2dn00-libXau-1.0.12
  /nix/store/hx0kbryivbs7qccnvpmr17y6x818dhxc-libXdmcp-1.1.5
  /nix/store/9mcjnb75xq17mvr8ikm3sg5yhx6ga62r-libuv-1.50.0
  /nix/store/qn01pv62sbpzbsy0a6m0q23syrmkk3bv-libxcb-1.17.0
  /nix/store/2l8jg5lpi7084sc1q33jmpd7fph41n2g-libxcb-1.17.0-dev
  /nix/store/pdnqlnvxiq1926kqjzxjln4d3147z54w-libxml2-2.13.8-bin
  /nix/store/cisb0723v3pgp74f2lj07z5d6w3j77sl-libxml2-2.13.8-dev
  /nix/store/1nr08hjvq88zipklww1sqgk6m8dwy3mi-lz4-1.10.0
  /nix/store/7ld4hdn561a4vkk5hrkdhq8r6rxw8shl-lz4-1.10.0-dev
  /nix/store/51sr6m5fb8fff9vydnz7gkqyl5sjpixl-lz4-1.10.0-lib
  /nix/store/zhc9magz5avi031ckvr5clj1m7p94dbn-miniz-3.0.2
  /nix/store/93p8lzm2pajznwjanciiq3zggqndykyy-ninja-1.12.1
  /nix/store/z278gk4ih6z5cfid20wkk44lakyzdg9j-rhash-1.4.4
  /nix/store/gyf8x1fx2k70dbb5njlvhpbjnbq49qr2-version-check-hook
  /nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1
copying path '/nix/store/zhc9magz5avi031ckvr5clj1m7p94dbn-miniz-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gyf8x1fx2k70dbb5njlvhpbjnbq49qr2-version-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/md2xby1crkqali9yg9gjaqjqkjvis4vb-find-xml-catalogs-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/93p8lzm2pajznwjanciiq3zggqndykyy-ninja-1.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xcvj6pb5s4as0ar3nr4r03q0s5wiwwk5-curl-8.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/454vbl0gbp5skfwrsyjis40m84r9p483-glslang-15.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pdnqlnvxiq1926kqjzxjln4d3147z54w-libxml2-2.13.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/51sr6m5fb8fff9vydnz7gkqyl5sjpixl-lz4-1.10.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9mcjnb75xq17mvr8ikm3sg5yhx6ga62r-libuv-1.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1nr08hjvq88zipklww1sqgk6m8dwy3mi-lz4-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z278gk4ih6z5cfid20wkk44lakyzdg9j-rhash-1.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/psjc7gv2314bxncywpvsg76gvbk2dn00-libXau-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/hx0kbryivbs7qccnvpmr17y6x818dhxc-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/qn01pv62sbpzbsy0a6m0q23syrmkk3bv-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cisb0723v3pgp74f2lj07z5d6w3j77sl-libxml2-2.13.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ld4hdn561a4vkk5hrkdhq8r6rxw8shl-lz4-1.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6' from 'https://cache.nixos.org'...
copying path '/nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12' from 'https://cache.nixos.org'...
copying path '/nix/store/2l8jg5lpi7084sc1q33jmpd7fph41n2g-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kslcdqgk54xjaxmd0zr0scajsl001nrs-glslang-15.3.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2flicyi5im9hxsv3nqaawqmcc29x9bng-glslang-15.3.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/c3zffy7z8zmhpqh2hp2yyy5pv80m30db-shader-slang-2025.10.4.drv'...
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/4mr0s6qzhqcl0mjri7309wl9q9llp26k-source
source root is source
Running phase: patchPhase
applying patch /nix/store/6fn4h0zavqq8kb0rw6gvkkfrrm3ikvmv-1-find-packages.patch
patching file CMakeLists.txt
Hunk #2 succeeded at 377 (offset -11 lines).
patching file external/CMakeLists.txt
Hunk #1 FAILED at 117.
Hunk #2 succeeded at 148 (offset 10 lines).
Hunk #3 succeeded at 167 (offset 10 lines).
1 out of 3 hunks FAILED -- saving rejects to file external/CMakeLists.txt.rej
error: Cannot build '/nix/store/c3zffy7z8zmhpqh2hp2yyy5pv80m30db-shader-slang-2025.10.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fax0725wf04qh2jg486qaazvn7d5hjk1-shader-slang-2025.10.4-dev
         /nix/store/ijkn7nz00957gv6hpgcx4bl80nbakxi0-shader-slang-2025.10.4-debug
         /nix/store/jy4d2378a141giql6k5pk51nxndw9svp-shader-slang-2025.10.4-doc
         /nix/store/mc9xswsn2cjwr0rnwm57g5s4135xbvaa-shader-slang-2025.10.4
       Last 14 log lines:
       > structuredAttrs is enabled
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/4mr0s6qzhqcl0mjri7309wl9q9llp26k-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/6fn4h0zavqq8kb0rw6gvkkfrrm3ikvmv-1-find-packages.patch
       > patching file CMakeLists.txt
       > Hunk #2 succeeded at 377 (offset -11 lines).
       > patching file external/CMakeLists.txt
       > Hunk #1 FAILED at 117.
       > Hunk #2 succeeded at 148 (offset 10 lines).
       > Hunk #3 succeeded at 167 (offset 10 lines).
       > 1 out of 3 hunks FAILED -- saving rejects to file external/CMakeLists.txt.rej
       For full logs, run:
         nix log /nix/store/c3zffy7z8zmhpqh2hp2yyy5pv80m30db-shader-slang-2025.10.4.drv

```
