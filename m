From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: clean up toPythonModule
Date: Thu, 20 Jun 2024 09:59:16 +0000
Message-ID: <320965.rc1647319635@nixpkgs.nixlore.dev>
In-Reply-To: <320965.rc1647301324@nixpkgs.nixlore.dev>
References: <320965@nixpkgs.nixlore.dev> <320965.rc1647301324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320965#discussion_r1647319635
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/add_missing_cstdint.patch b/pkgs/development/python-modules/segyio/add_missing_cstdint.patch
> @@ -0,0 +1,47 @@
> [...]
> +index 6c6553bc7..654075be9 100644
> +--- a/python/setup.py
> ++++ b/python/setup.py
> +@@ -1,6 +1,6 @@
> + import os
> + import sys
> +-import skbuild
> ++import skbuild  # pip install scikit-build

This patch is directly taken from https://github.com/equinor/segyio/pull/570, to avoid force pushes I didn't use `fetchpatch`
