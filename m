From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slade: 3.2.6 -> 3.2.7
Date: Thu, 27 Mar 2025 16:45:06 +0000
Message-ID: <375215.c2758718335@nixpkgs.nixlore.dev>
In-Reply-To: <375215@nixpkgs.nixlore.dev>
References: <375215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375215#issuecomment-2758718335
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer works!
The log:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l470rjcpwgg171bs7wmxfq41z8ard6zn-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fhc99xiwi018cqigflfnd76p05mjkg22-slade-3.2.7/share/loca>
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8v6k283dpbc0qkdq81nb6mrxrgcb10i1-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- wx-config used is: /nix/store/46rwb13dcgl0z2ql07xbjzp2rmjrply0-wxwidgets-3.2.6/bin/wx-config
-- wxWidgets version is: 3.2.6
-- gtk version is: 3
-- Found wxWidgets: -L/nix/store/46rwb13dcgl0z2ql07xbjzp2rmjrply0-wxwidgets-3.2.6/lib;-pthread;;;-L/nix/store/ylzpk54f82kc888pr4325ynshk48la6i-libglvnd-1.7.0/lib;-L/nix/store/q6063jl4mgbz9fk8hnfy1l5m8y9vldl5-glu-9.0.3/lib;-lwx_gtk3u_aui-3.2;-lwx_gtk3u_gl-3.2;-lwx_gtk3u_stc>
CMake Error at /nix/store/gyn8zrrgzk3h47izzlym76vqz0q2ymvd-sfml-3.0.0/lib/cmake/SFML/SFMLConfig.cmake:182 (message):
  Requested SFML configuration (Shared) was not found
Call Stack (most recent call first):
  cmake/unix.cmake:82 (find_package)
  src/CMakeLists.txt:42 (include)
CMake Error at cmake/unix.cmake:82 (find_package):
  Found package configuration file:
    /nix/store/gyn8zrrgzk3h47izzlym76vqz0q2ymvd-sfml-3.0.0/lib/cmake/SFML/SFMLConfig.cmake
  but it set SFML_FOUND to FALSE so package "SFML" is considered to be NOT
  FOUND.
Call Stack (most recent call first):
  src/CMakeLists.txt:42 (include)
-- Configuring incomplete, errors occurred!
```
