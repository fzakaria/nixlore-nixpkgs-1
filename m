From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blender-4.2.3
Date: Sun, 10 Nov 2024 13:46:46 +0000
Message-ID: <354482.c2466743044@nixpkgs.nixlore.dev>
In-Reply-To: <354482@nixpkgs.nixlore.dev>
References: <354482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354482#issuecomment-2466743044
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is:
```
In file included from /build/source/intern/cycles/scene/image.cpp:9:
/build/source/intern/cycles/scene/../scene/image_vdb.h:12:12: fatal error: nanovdb/util/GridHandle.h: No such file or directory
   12 | #  include <nanovdb/util/GridHandle.h>
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [intern/cycles/scene/CMakeFiles/cycles_scene.dir/build.make:286: intern/cycles/scene/CMakeFiles/cycles_scene.dir/image.cpp.o] Error 1
```
