From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Tue, 13 Feb 2024 21:37:03 +0000
Message-ID: <285505.c1942650667@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1942650667
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
-- Checking for module 'davix'
--   Found davix, version 0.8.5
-- Performing Test CURL_PIPELINING
-- Performing Test CURL_PIPELINING - Success
-- ----------------------------------------
-- Installation path: /nix/store/sj2xk6dga4vqij9r0xqnq60v7dvwxdrm-xrootd-5.6.6
-- C Compiler:        /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/clang
-- C++ Compiler:      /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/clang++
-- Build type:        Release
-- Plug-in version:   5
-- 
-- Ceph support:      disabled
-- Readline support:  yes
-- FUSE support:      disabled
-- Kerberos5 support: yes
-- XrdCl:             yes
-- XrdClHttp:         yes
-- HTTP support:      yes
-- HTTP TPC support:  yes
-- VOMS support:      disabled
-- Python support:    disabled
-- Erasure coding:    disabled
-- Macaroons:         disabled
-- SciTokens:         yes
-- Tests:             yes
-- ----------------------------------------
CMake Error at cmake/XRootDSummary.cmake:46 (message):
  Could not enable feature: FUSE
Call Stack (most recent call first):
  CMakeLists.txt:55 (include)


-- Configuring incomplete, errors occurred!
```
