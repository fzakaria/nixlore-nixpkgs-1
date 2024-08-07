From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: fix darwin and more broadly clang builds
Date: Wed, 07 Aug 2024 23:27:43 +0000
Message-ID: <330670.c2274512900@nixpkgs.nixlore.dev>
In-Reply-To: <330670@nixpkgs.nixlore.dev>
References: <330670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330670#issuecomment-2274512900
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I didn't check all of the 6 "new failures" but I did check the first two (`pymol.dist` and `python311Packages.pydicom-seg.dist`) which fail on master as well and that lends credence to the theory that these are not truly new failures as-in "caused by this PR."
