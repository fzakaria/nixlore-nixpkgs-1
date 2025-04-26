From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: 4.3.2 -> 4.3.5
Date: Sat, 26 Apr 2025 09:28:02 +0000
Message-ID: <401904.c2831990083@nixpkgs.nixlore.dev>
In-Reply-To: <401904@nixpkgs.nixlore.dev>
References: <401904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401904#issuecomment-2831990083
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on x86_64-linux

End of build log
```console
ente-auth> [  +63 ms] Building Linux application...
ente-auth> [   +7 ms] executing: [build/linux/x64/release/] cmake -G Ninja -DCMAKE_BUILD_TYPE=Release -DFLUTTER_TARGET_PLATFORM=linux-x64 /build/source/auth/linux
ente-auth> [ +739 ms] -- The CXX compiler identification is Clang 19.1.7
ente-auth> [  +34 ms] -- Detecting CXX compiler ABI info
ente-auth> [ +323 ms] -- Detecting CXX compiler ABI info - done
ente-auth> [  +93 ms] -- Check for working CXX compiler: /nix/store/32jfd5s845ys74nkzlgsh7cnq83y4lri-clang-wrapper-19.1.7/bin/clang++ - skipped
ente-auth> [   +9 ms] -- Detecting CXX compile features
ente-auth> [   +2 ms] -- Detecting CXX compile features - done
ente-auth> [ +132 ms] -- Found PkgConfig: /nix/store/bbp56ai8w43xkfisar83h37imjdlcx6r-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
ente-auth> [        ] -- Checking for module 'gtk+-3.0'
ente-auth> [  +62 ms] --   Found gtk+-3.0, version 3.24.49
ente-auth> [ +504 ms] -- Checking for module 'glib-2.0'
ente-auth> [  +34 ms] --   Found glib-2.0, version 2.82.5
ente-auth> [  +83 ms] -- Checking for module 'gio-2.0'
ente-auth> [  +34 ms] --   Found gio-2.0, version 2.82.5
ente-auth> [ +145 ms] -- Checking for module 'libsecret-1>=0.18.4'
ente-auth> [  +39 ms] --   Found libsecret-1, version 0.21.7
ente-auth> [ +181 ms] -- Checking for module 'ayatana-appindicator3-0.1'
ente-auth> [  +50 ms] --   Found ayatana-appindicator3-0.1, version 0.5.92
ente-auth> [ +692 ms] -- The C compiler identification is Clang 19.1.7
ente-auth> [  +24 ms] -- Detecting C compiler ABI info
ente-auth> [ +267 ms] -- Detecting C compiler ABI info - done
ente-auth> [  +97 ms] -- Check for working C compiler: /nix/store/32jfd5s845ys74nkzlgsh7cnq83y4lri-clang-wrapper-19.1.7/bin/clang - skipped
ente-auth> [        ] -- Detecting C compile features
ente-auth> [   +1 ms] -- Detecting C compile features - done
ente-auth> [  +89 ms] CMake Error at /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
ente-auth> [   +1 ms]   Could NOT find Java (missing: Java_JAVA_EXECUTABLE Java_JAR_EXECUTABLE
ente-auth> [        ]   Java_JAVAC_EXECUTABLE Java_JAVAH_EXECUTABLE Java_JAVADOC_EXECUTABLE)
ente-auth> [        ] Call Stack (most recent call first):
ente-auth> [        ]   /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
ente-auth> [        ]   /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/share/cmake-3.31/Modules/FindJava.cmake:326 (find_package_handle_standard_args)
ente-auth> [        ]   flutter/ephemeral/.plugin_symlinks/jni/src/CMakeLists.txt:31 (find_package)
ente-auth> [        ] -- Configuring incomplete, errors occurred!
ente-auth> [  +18 ms] Building Linux application... (completed in 3.7s)
ente-auth> [   +1 ms] "flutter linux" took 5,395ms.
ente-auth> [   +3 ms] Unable to generate build files
ente-auth> [        ]
ente-auth>            #0      throwToolExit (package:flutter_tools/src/base/common.dart:10:3)
ente-auth>            #1      _runCmake (package:flutter_tools/src/linux/build_linux.dart:174:5)
ente-auth>            <asynchronous suspension>
ente-auth>            #2      buildLinux (package:flutter_tools/src/linux/build_linux.dart:81:5)
ente-auth>            <asynchronous suspension>
ente-auth>            #3      BuildLinuxCommand.runCommand (package:flutter_tools/src/commands/build_linux.dart:87:5)
ente-auth>            <asynchronous suspension>
ente-auth>            #4      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1408:27)
ente-auth>            <asynchronous suspension>
ente-auth>            #5      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:153:19)
ente-auth>            <asynchronous suspension>
ente-auth>            #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
ente-auth>            <asynchronous suspension>
ente-auth>            #7      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:416:9)
ente-auth>            <asynchronous suspension>
ente-auth>            #8      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:153:19)
ente-auth>            <asynchronous suspension>
ente-auth>            #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:364:5)
ente-auth>            <asynchronous suspension>
ente-auth>            #10     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:130:9)
ente-auth>            <asynchronous suspension>
ente-auth>            #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:153:19)
ente-auth>            <asynchronous suspension>
ente-auth>            #12     main (package:flutter_tools/executable.dart:93:3)
ente-auth>            <asynchronous suspension>
ente-auth>
ente-auth>
ente-auth> [   +1 ms] Running 1 shutdown hook
ente-auth> [        ] Shutdown hooks complete
ente-auth> [   +3 ms] exiting with code 1
```
Edit: also fails on aarch64-linux with the same message, how did you build it?
