From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.29.6 -> 3.30.4
Date: Sat, 20 Jul 2024 13:54:51 +0000
Message-ID: <328256.c2241158985@nixpkgs.nixlore.dev>
In-Reply-To: <328256@nixpkgs.nixlore.dev>
References: <328256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328256#issuecomment-2241158985
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks cmake-minimal on aarch64-darwin.

```
Running phase: patchPhase
applying patch /nix/store/k0qj9nfiy76y67ga43pszjqdk8f3915i-001-search-path.diff
patching file Modules/Platform/UnixPaths.cmake
Hunk #1 succeeded at 29 (offset 3 lines).
Hunk #2 succeeded at 48 (offset 4 lines).
patching file Modules/Platform/WindowsPaths.cmake
Hunk #1 succeeded at 71 (offset 1 line).
applying patch /nix/store/7yjka9xvfmk5s2cn1alkqlmkbqifcgv6-002-application-services.diff
patching file Source/CMakeLists.txt
Hunk #1 succeeded at 1022 (offset 106 lines).
patching file Source/cmGlobalXCodeGenerator.cxx
Hunk #1 succeeded at 58 (offset 2 lines).
patching file Utilities/cmlibarchive/CMakeLists.txt
Hunk #1 succeeded at 2081 (offset 40 lines).
applying patch /nix/store/rq41inv92jszcs5x62nc5cci5hapbjpw-003-libuv-application-services.diff
patching file Utilities/cmlibuv/CMakeLists.txt
Hunk #1 succeeded at 195 (offset 2 lines).
patching file Utilities/cmlibuv/src/unix/fsevents.c
Hunk #3 succeeded at 913 (offset -7 lines).
applying patch /nix/store/08g21p1mryn3n3b2xi2jy68d7flj8j9n-005-remove-systemconfiguration-dep.diff
patching file Utilities/cmcurl/CMakeLists.txt
Hunk #1 succeeded at 466 with fuzz 1 (offset -4 lines).
patching file Utilities/cmcurl/lib/curl_setup.h
Hunk #1 FAILED at 255.
1 out of 1 hunk FAILED -- saving rejects to file Utilities/cmcurl/lib/curl_setup.h.rej
```
