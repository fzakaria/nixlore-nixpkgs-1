From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Wed, 21 Aug 2024 19:25:40 +0000
Message-ID: <332035.c2302856980@nixpkgs.nixlore.dev>
In-Reply-To: <332035@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#issuecomment-2302856980
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to add myself as a `libresample` maintainer, to fix the `libresample` tests and update the build system patch, to do the necessary things to make it work with MinGW-w64 cross‐compilation, and to vendor PR‐based patches to make Alyssa happy. I am still waiting on `libresample` upstream to accept the final version of the Meson build system patch, but I don’t expect there to be any issues with it. I will work with them and bump to whatever the final upstream release is.

Marking this as ready for review because I don’t want to block FFmpeg 4 work on `libresample` upstream. @ggPeti, would be great if you could take another look!
