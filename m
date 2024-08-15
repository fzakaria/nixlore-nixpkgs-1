From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vulkan-validation-layers
Date: Thu, 15 Aug 2024 10:24:53 +0000
Message-ID: <334822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334822
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃        > make[2]: *** [layers/CMakeFiles/vvl.dir/build.make:286: layers/CMakeFiles/vvl.dir/best_practices/bp_video.c…
┃        > make[2]: *** [layers/CMakeFiles/vvl.dir/build.make:272: layers/CMakeFiles/vvl.dir/best_practices/bp_synchro…
┃        > In file included from /build/source/layers/./state_tracker/pipeline_state.h:27,
┃        >                  from /build/source/layers/./state_tracker/cmd_buffer_state.h:24,
┃        >                  from /build/source/layers/./best_practices/best_practices_validation.h:24,
┃        >                  from /build/source/layers/best_practices/bp_pipeline.cpp:20:
┃        > /build/source/layers/./utils/shader_utils.h:28:10: fatal error: spirv-tools/libspirv.h: No such file or directory
┃        >    28 | #include <spirv-tools/libspirv.h>
┃        >       |          ^~~~~~~~~~~~~~~~~~~~~~~~
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334822
