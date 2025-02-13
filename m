From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Thu, 13 Feb 2025 00:01:44 +0000
Message-ID: <380725.c2655117838@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#issuecomment-2655117838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if libsafestring_shared.so exits on darwin ?

Here is what the folder contains at the beginning of the `installPhase`:
```
----------------END TEST--------------------
Running phase: installPhase
---------------------------------------
total 356
drwxr-xr-x 13 _nixbld1 nixbld    416 Feb 13 00:00 .
drwxr-xr-x 21 _nixbld1 nixbld    672 Feb 13 00:00 ..
-rw-r--r--  1 _nixbld1 nixbld  25479 Feb 13 00:00 CMakeCache.txt
drwxr-xr-x 16 _nixbld1 nixbld    512 Feb 13 00:00 CMakeFiles
-r--r--r--  1 _nixbld1 nixbld   4346 Feb 13 00:00 CPackConfig.cmake
-r--r--r--  1 _nixbld1 nixbld   4841 Feb 13 00:00 CPackSourceConfig.cmake
-rw-r--r--  1 _nixbld1 nixbld  83647 Feb 13 00:00 Makefile
-rw-r--r--  1 _nixbld1 nixbld   8730 Feb 13 00:00 cmake_install.cmake
-rwxr-xr-x  1 _nixbld1 nixbld  87840 Feb 13 00:00 libsafestring_shared.1.2.0.dylib
lrwxr-xr-x  1 _nixbld1 nixbld     32 Feb 13 00:00 libsafestring_shared.dylib -> libsafestring_shared.1.2.0.dylib
-rw-r--r--  1 _nixbld1 nixbld 125000 Feb 13 00:00 libsafestring_static.a
-rw-r--r--  1 _nixbld1 nixbld   2796 Feb 13 00:00 safestringConfig.cmake
drwxr-xr-x  6 _nixbld1 nixbld    192 Feb 13 00:00 unittests
cp: cannot stat '../libsafestring_shared.so': No such file or directory
```
