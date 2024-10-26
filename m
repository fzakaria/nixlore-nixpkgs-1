From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpolkitagent: init at 0.1.1
Date: Sat, 26 Oct 2024 15:04:40 +0000
Message-ID: <351462.c2439614279@nixpkgs.nixlore.dev>
In-Reply-To: <351462@nixpkgs.nixlore.dev>
References: <351462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351462#issuecomment-2439614279
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently build fails with
```
[ 91%] Building CXX object CMakeFiles/hyprpolkitagent.dir/build/.qt/rcc/qrc_hyprpolkitagent_raw_qml_0.cpp.o
/build/source/src/core/Agent.cpp:4:10: fatal error: print: No such file or directory
    4 | #include <print>
      |          ^~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprpolkitagent.dir/build.make:180: CMakeFiles/hyprpolkitagent.dir/src/core/Agent.cpp.o] Error 1
```
