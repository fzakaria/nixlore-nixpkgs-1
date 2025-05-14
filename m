From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrift: fix cross build
Date: Wed, 14 May 2025 06:19:00 +0000
Message-ID: <394387.c2878821024@nixpkgs.nixlore.dev>
In-Reply-To: <394387@nixpkgs.nixlore.dev>
References: <394387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394387#issuecomment-2878821024
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp_cob.dir/build.make:74: lib/cpp/test/gen-cpp/ChildService.cpp] Error 126
make[2]: *** Waiting for unfinished jobs....
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [test/cpp/CMakeFiles/crosstestgencpp.dir/build.make:74: test/cpp/gen-cpp/SecondService.cpp] Error 126
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp_cob.dir/build.make:93: lib/cpp/test/gen-cpp/DebugProtoTest_types.cpp] Error 126
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:106: lib/cpp/test/gen-cpp/EnumTest_types.cpp] Error 126
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:93: lib/cpp/test/gen-cpp/DebugProtoTest_types.cpp] Error 126
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:74: lib/cpp/test/gen-cpp/AnnotationTest_constants.cpp] Error 126
make[2]: *** [test/cpp/CMakeFiles/crossspecificnamegencpp.dir/build.make:74: test/cpp/gen-cpp/EchoService.cpp] Error 126
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:143: lib/cpp/test/gen-cpp/OneWayService.cpp] Error 126
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:113: lib/cpp/test/gen-cpp/OptionalRequiredTest_types.cpp] Error 126
make[2]: *** [test/cpp/CMakeFiles/crossstressgencpp.dir/build.make:74: test/cpp/gen-cpp/Service.cpp] Error 126
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[1]: *** [CMakeFiles/Makefile2:2553: test/cpp/CMakeFiles/crosstestgencpp.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1593: lib/cpp/test/CMakeFiles/testgencpp_cob.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:2619: test/cpp/CMakeFiles/crossspecificnamegencpp.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:2586: test/cpp/CMakeFiles/crossstressgencpp.dir/all] Error 2
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [tutorial/cpp/CMakeFiles/tutorialgencpp.dir/build.make:74: tutorial/cpp/gen-cpp/Calculator.cpp] Error 126
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:120: lib/cpp/test/gen-cpp/Recursive_types.cpp] Error 126
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:127: lib/cpp/test/gen-cpp/SecondService.cpp] Error 126
make[1]: *** [CMakeFiles/Makefile2:2454: tutorial/cpp/CMakeFiles/tutorialgencpp.dir/all] Error 2
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:153: lib/cpp/test/gen-cpp/TypedefTest_types.cpp] Error 126
make[1]: *** [CMakeFiles/Makefile2:1561: lib/cpp/test/CMakeFiles/testgencpp.dir/all] Error 2
[ 52%] Building Python library
/nix/store/279qiihdj18834hjghn0hfpdn1952nmk-bash-5.2p37/bin/bash: line 1: /build/thrift-0.18.1/build/compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [lib/py/CMakeFiles/python_build.dir/build.make:71: lib/py/CMakeFiles/python_build] Error 126
make[1]: *** [CMakeFiles/Makefile2:2825: lib/py/CMakeFiles/python_build.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```

Seems to affect some tests, and the Python bindings
