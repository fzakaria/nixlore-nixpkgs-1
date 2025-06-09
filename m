From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-05-24 -> 0-unstable-2025-06-03
Date: Mon, 09 Jun 2025 15:19:30 +0000
Message-ID: <414211.c2956112617@nixpkgs.nixlore.dev>
In-Reply-To: <414211@nixpkgs.nixlore.dev>
References: <414211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414211#issuecomment-2956112617
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ladybird> -- The C compiler identification is Clang 19.1.7
ladybird> -- The CXX compiler identification is Clang 19.1.7
ladybird> -- Detecting C compiler ABI info
ladybird> -- Detecting C compiler ABI info - failed
ladybird> -- Check for working C compiler: /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/clang
ladybird> -- Check for working C compiler: /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/clang - broken
ladybird> CMake Error at /nix/store/446sv4sjjz03j7zw44icjbd81mfl8inx-cmake-3.31.6/share/cmake-3.31/Modules/CMakeTestCCompiler.cmake:67 (message):
ladybird>   The C compiler
ladybird> 
ladybird>     "/nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/clang"
ladybird> 
ladybird>   is not able to compile a simple test program.
ladybird> 
ladybird>   It fails with the following output:
ladybird> 
ladybird>     Change Dir: '/tmp/nix-build-ladybird-0-unstable-2025-06-03.drv-0/source/build/CMakeFiles/CMakeScratch/TryCompile-iSfVzR'
ladybird>     
ladybird>     Run Build Command(s): /nix/store/7xl5lynglh18jmk6s44q5win7n496yy4-ninja-1.12.1/bin/ninja -v cmTC_9f6d5
ladybird>     [1/2] /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/clang   -isysroot /nix/store/27sjzrg07623galwnxrz4ch8nndr5kqa-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -MD -MT CMakeFiles/cmTC_9f6d5.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_9f6d5.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_9f6d5.dir/testCCompiler.c.o -c /tmp/nix-build-ladybird-0-unstable-2025-06-03.drv-0/source/build/CMakeFiles/CMakeScratch/TryCompile-iSfVzR/testCCompiler.c
ladybird>     [2/2] : && /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/clang -isysroot /nix/store/27sjzrg07623galwnxrz4ch8nndr5kqa-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names  CMakeFiles/cmTC_9f6d5.dir/testCCompiler.c.o -o cmTC_9f6d5   && :
ladybird>     FAILED: cmTC_9f6d5 
ladybird>     : && /nix/store/cvhbqa01i5yy7xmmpqp1hbnvq7kpvgsx-clang-wrapper-19.1.7/bin/clang -isysroot /nix/store/27sjzrg07623galwnxrz4ch8nndr5kqa-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names  CMakeFiles/cmTC_9f6d5.dir/testCCompiler.c.o -o cmTC_9f6d5   && :
ladybird>     ld: library not found for -lGL
ladybird>     clang: error: linker command failed with exit code 1 (use -v to see invocation)
ladybird>     ninja: build stopped: subcommand failed.
ladybird>     
ladybird>     
ladybird> 
ladybird>   
ladybird> 
ladybird>   CMake will not be able to correctly generate this project.
ladybird> Call Stack (most recent call first):
ladybird>   CMakeLists.txt:30 (project)
```

Doesn't build on darwin
