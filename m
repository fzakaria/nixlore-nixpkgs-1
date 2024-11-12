From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: make qtwebengine an optional dependency
Date: Tue, 12 Nov 2024 19:32:12 +0000
Message-ID: <349497.c2471399002@nixpkgs.nixlore.dev>
In-Reply-To: <349497@nixpkgs.nixlore.dev>
References: <349497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349497#issuecomment-2471399002
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased the changes onto `master`, but the build on `darwin` is still failing, as shown in the OfBorg logs:
```
-- Checking that std::from_chars for floats is supported by the C++ library - NO
-- CPM: Adding package fast_float@6.1.0 (v6.1.0)
CMake Error at /nix/store/wjja52fahksjwnikmy09n5y2pa7dymma-cmake-3.30.4/share/cmake-3.30/Modules/ExternalProject/shared_internal_commands.cmake:951 (message):
  error: could not find git for clone of fast_float-populate
Call Stack (most recent call first):
  /nix/store/wjja52fahksjwnikmy09n5y2pa7dymma-cmake-3.30.4/share/cmake-3.30/Modules/ExternalProject.cmake:3035 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)
```
