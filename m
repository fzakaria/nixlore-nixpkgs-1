From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Tue, 19 Mar 2024 16:33:47 +0000
Message-ID: <287846.c2007641025@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2007641025
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review`, currently stuck on `rocblas`, seems to hang "forever" on `4 warnings generated when compiling for gfx942`. I plan on letting it sit for some hours to see if it is doing something that is not showing but from CPU/RAM usage it doesn't look like it...

Edit, it seems like `clang` is doing something: `2855456 nixbld10  20   0  655788 586932  65536 R 100,0   0,2   2:13.88 clang-17`

Other than that 46/54 packages are built so it looks optimistic.
