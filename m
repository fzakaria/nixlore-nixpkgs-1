From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flax: 0.10.1 -> 0.10.2
Date: Mon, 10 Feb 2025 21:26:00 +0000
Message-ID: <357410.c2649276145@nixpkgs.nixlore.dev>
In-Reply-To: <357410@nixpkgs.nixlore.dev>
References: <357410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357410#issuecomment-2649276145
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERR:
CMake Error at /nix/store/1xi77l2svnjfr1xljxrhinrvv8w1wgqr-python3.12-nanobind-2.4.0/lib/python3.12/site-packages/nanobind/cmake/nanobind-config.cmake:4 (message):
  You must invoke 'find_package(Python COMPONENTS Interpreter Development
  REQUIRED)' prior to including nanobind.
Call Stack (most recent call first):
  CMakeLists.txt:20 (find_package)

```
Maybe upstream never bothered trying to build flaxlib after making that change.... Or their meson wrap is doing something funny.
