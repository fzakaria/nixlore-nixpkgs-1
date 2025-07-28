From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Mon, 28 Jul 2025 15:24:00 +0000
Message-ID: <419421.c3127743823@nixpkgs.nixlore.dev>
In-Reply-To: <419421@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#issuecomment-3127743823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess that darwin combines those two folders into one:

> CMake/
> CMake/cmake-toolchain-mingw64-x86_64.cmake
> cmake/
> cmake/Findiniparser.cmake

You probably want https://github.com/isledecomp/isle-portable/commit/1f1787b5ac8b1a5940b0f42e4a89e738f707cbc7
