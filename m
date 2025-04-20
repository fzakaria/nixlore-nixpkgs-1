From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 2.1.8 -> 2.2.4
Date: Sun, 20 Apr 2025 00:41:04 +0000
Message-ID: <400205.c2816925505@nixpkgs.nixlore.dev>
In-Reply-To: <400205@nixpkgs.nixlore.dev>
References: <400205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400205#issuecomment-2816925505
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently failing with below despite both jack2 and soxr being above the min version
```
qmmp> CMake Error in src/plugins/Output/jack/CMakeLists.txt:
qmmp>   Imported target "PkgConfig::JACK" includes non-existent path
qmmp>
qmmp>     "/nix/store/a6cry6a81f57wkvllav2nz1whyawcwd4-soxr-0.1.3/include"
qmmp>
qmmp>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
qmmp>
qmmp>   * The path was deleted, renamed, or moved to another location.
qmmp>
qmmp>   * An install or uninstall procedure did not complete successfully.
qmmp>
qmmp>   * The installation package was faulty and references files it does not
qmmp>   provide.
qmmp>
qmmp>
qmmp>
qmmp> CMake Error in src/plugins/Effect/soxr/CMakeLists.txt:
qmmp>   Imported target "PkgConfig::SOXR" includes non-existent path
qmmp>
qmmp>     "/nix/store/a6cry6a81f57wkvllav2nz1whyawcwd4-soxr-0.1.3/include"
qmmp>
qmmp>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
qmmp>
qmmp>   * The path was deleted, renamed, or moved to another location.
qmmp>
qmmp>   * An install or uninstall procedure did not complete successfully.
qmmp>
qmmp>   * The installation package was faulty and references files it does not
qmmp>   provide.
```
