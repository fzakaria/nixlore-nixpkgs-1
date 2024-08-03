From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ale-py: 0.9.0 -> 0.9.1
Date: Sat, 03 Aug 2024 14:34:49 +0000
Message-ID: <331510.rc1702793711@nixpkgs.nixlore.dev>
In-Reply-To: <331510.patch.8a67aa85343f@nixpkgs.nixlore.dev>
References: <331510@nixpkgs.nixlore.dev> <331510.patch.8a67aa85343f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331510#discussion_r1702793711
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ale-py/cmake-pybind11.patch b/pkgs/development/python-modules/ale-py/cmake-pybind11.patch

How about a patch to relax the pybind11 version?
https://github.com/Farama-Foundation/Arcade-Learning-Environment/blob/aff5939521687ad778c420f170883a169814ab2c/src/python/CMakeLists.txt#L3-L15

```diff
--- find_package(pybind11 ${PYBIND11_VER} QUIET)
+++ find_package(pybind11 QUIET)
```
