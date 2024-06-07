From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Fri, 07 Jun 2024 18:13:52 +0000
Message-ID: <315409.c2155302862@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2155302862
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build it locally but it's failing during a CMake FetchContent operation with :

```
CMake Error at /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FetchContent.cmake:1714 (message):
  Build step for libcoap failed: 1
Call Stack (most recent call first):
  /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FetchContent.cmake:1854:EVAL:2 (__FetchContent_directPopulate)
  /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FetchContent.cmake:1854 (cmake_language)
  /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FetchContent.cmake:2081 (FetchContent_Populate)
  3rdparty/libossia/cmake/deps/coap.cmake:37 (FetchContent_MakeAvailable)
  3rdparty/libossia/cmake/OssiaDeps.cmake:107 (include)
  3rdparty/libossia/CMakeLists.txt:36 (include)
```
