From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.26.0 -> 1.27.0
Date: Mon, 26 Feb 2024 01:11:42 +0000
Message-ID: <291030.c1963151307@nixpkgs.nixlore.dev>
In-Reply-To: <291030@nixpkgs.nixlore.dev>
References: <291030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291030#issuecomment-1963151307
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails spectactularly on aarch64-darwin in cmake, right before reaching c-ares.

```
┃        > CMake 3.28.2, Copyright 2000-2023 Kitware, Inc. and Contributors
┃        > ---------------------------------------------
┃        > Error when bootstrapping CMake:
┃        > Cannot find appropriate C compiler on this system.
┃        > Please specify one using environment variable CC.
┃        > See cmake_bootstrap.log for compilers attempted.
┃        >
┃        > ---------------------------------------------
┃        > Log of errors: /private/tmp/nix-build-cmake-3.28.2.drv-0/cmake-3.28.2/Bootstrap.cmk/cmake_bootstrap.log
┃        > ---------------------------------------------
┃        For full logs, run 'nix log /nix/store/z4ssj7sg3prxc37ghyfgrpzzry296s8n-cmake-3.28.2.drv'.
```
