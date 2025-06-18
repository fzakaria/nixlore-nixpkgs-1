From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Wed, 18 Jun 2025 22:02:32 +0000
Message-ID: <398727.c2985814799@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#issuecomment-2985814799
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s still an open question about the top-level `libcxx`, but I updated the PR to drop the LLVM changes. It now only switches Darwin to the system libc++. I may open a PR for the `llvmPackage.libcxx` conditional to simplify it, but it’s not really a big deal as-is currently.
