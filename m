From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 04 Feb 2026 22:53:09 +0000
Message-ID: <267311.c3850142581@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3850142581
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This build time dependency doesn't necessarily create a dependency in the build result between `qt6.v4l-utils` to `buildPackages.qt6.qtbase`. Have you tried building these derivations?

I figured out as much, but I try to minimize the amount of packages that I have to build, and the build plan contained two full builds of `qt6.qtbase` (and more), so I just substituted `ffmpeg_7` by a natively-built version. (Which I try to do as much as possible anyway.)

A PR for `libv4l` is already filed.
