From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.11.3 -> 0.12.0
Date: Thu, 13 Jun 2024 13:07:54 +0000
Message-ID: <319406.c2165621186@nixpkgs.nixlore.dev>
In-Reply-To: <319406@nixpkgs.nixlore.dev>
References: <319406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319406#issuecomment-2165621186
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:
```
nheko> CMake Error at CMakeLists.txt:242 (find_package):
nheko>   By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
nheko>   asked CMake to find a package configuration file provided by "Qt6", but
nheko>   CMake did not find one.
nheko> 
nheko>   Could not find a package configuration file provided by "Qt6" (requested
nheko>   version 6.5) with any of the following names:
nheko> 
nheko>     Qt6Config.cmake
nheko>     qt6-config.cmake
nheko> 
nheko>   Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
nheko>   to a directory containing one of the above files.  If "Qt6" provides a
nheko>   separate development package or SDK, be sure it has been installed.
nheko> 
nheko> 
nheko> -- Configuring incomplete, errors occurred!
```
