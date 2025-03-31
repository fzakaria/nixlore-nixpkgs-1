From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.0.5 -> 4.0.7
Date: Mon, 31 Mar 2025 07:20:52 +0000
Message-ID: <394681.c2765341628@nixpkgs.nixlore.dev>
In-Reply-To: <394681@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681#issuecomment-2765341628
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately build on `aarch64-darwin` is failing on `tiledb` (due to update in #386586)

```
[  0%] Building CXX object tiledb/sm/misc/CMakeFiles/math.dir/tdb_math.cc.o
CMake Error: Unable to read from file '../../../../../../../nix/store/6dhmi0kl8i6vi3m1j6w23g70c2vhyj5b-file-5.46/share/misc/magic.mgc': Can't lstat ../../../../../../../nix/store/6dhmi0kl8i6vi3m1j6w23g70c2vhyj5b-file-5.46/share/misc/magic.mgc
CMake Error at /tmp/nix-build-tiledb-2.27.2.drv-0/source/tiledb/sm/misc/generate_embedded_data_header.script.cmake:43 (file):
  file failed to compress:
  /tmp/nix-build-tiledb-2.27.2.drv-0/source/build/magic.mgc.zst
```
