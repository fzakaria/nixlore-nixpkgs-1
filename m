From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.cmake
Date: Wed, 03 Apr 2024 22:11:45 +0000
Message-ID: <271428.c2035690322@nixpkgs.nixlore.dev>
In-Reply-To: <271428@nixpkgs.nixlore.dev>
References: <271428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271428#issuecomment-2035690322
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need a static CMake to do a static build.

Well here I was just trying to build `pkgsStatic.libiio`, and then I realized that `cmake` was failing to build. In `pkgsStatic.libiio`, they already put `cmake` in `nativeBuildInputs`… so not sure why cmake is built statistically here and if it is expected or not.

> Did this ever work? 

No idea ^^ I was just playing with static building when discovering this bug.

> Does upstream cmake support being built statically? 

No idea either, but I do expect cmake to be usable to build static packages, whether cmake itself is built statistically or not.
