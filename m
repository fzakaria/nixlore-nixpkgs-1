From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Thu, 13 Mar 2025 13:29:06 +0000
Message-ID: <385329.c2721264733@nixpkgs.nixlore.dev>
In-Reply-To: <385329@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#issuecomment-2721264733
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it went further ! Great !

```
 > [ 69%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancConfiguration.cpp.o
 > [ 69%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancFindRequestHandler.cpp.o
 > [ 70%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancGetRequestHandler.cpp.o
 > [ 70%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancHttpHandler.cpp.o
 > [ 70%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancInitialization.cpp.o
 > /build/source/OrthancServer/Sources/OrthancInitialization.cpp:59:12: warning: undefining "__FILE__" []
 >    59 | #    undef __FILE__
 >       |            ^~~~~~~~
 > [ 71%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancMoveRequestHandler.cpp.o
 > [ 71%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancRestApi/OrthancRestAnonymizeModify.cpp.o
 > [ 71%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancRestApi/OrthancRestApi.cpp.o
 > [ 72%] Building CXX object CMakeFiles/ServerLibrary.dir/Sources/OrthancRestApi/OrthancRestArchive.cpp.o
 > /build/source/OrthancServer/Sources/OrthancInitialization.cpp: In function 'void Orthanc::OrthancInitialize(const char*)':
 > /build/source/OrthancServer/Sources/OrthancInitialization.cpp:340:5: error: 'GOOGLE_PROTOBUF_VERIFY_VERSION' was not declared in this scope; did you mean 'GOOGLE_PROTOBUF_SERIAL_ARENA_H__'?
 >   340 |     GOOGLE_PROTOBUF_VERIFY_VERSION;
 >       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 >       |     GOOGLE_PROTOBUF_SERIAL_ARENA_H__
 > make[2]: *** [CMakeFiles/ServerLibrary.dir/build.make:438: CMakeFiles/ServerLibrary.dir/Sources/OrthancInitialization.cpp.o] Error 1
 > make[2]: *** Waiting for unfinished jobs....
 > make[1]: *** [CMakeFiles/Makefile2:251: CMakeFiles/ServerLibrary.dir/all] Error 2
 > make: *** [Makefile:136: all] Error 2
 For full logs, run 'nix log /nix/store/1wni84fcmxrf78anjgxrd5fa3pjxgzj6-orthanc-1.12.6.drv'.
```

I will try to fix this new issue. 

> This is really hard for me to guess without an access to an instance of NixOS, unfortunately I don't have the time to learn how to use NixOS by myself.

I understand... but thanks for the help you already provided so far!
