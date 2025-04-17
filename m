From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Thu, 17 Apr 2025 00:14:33 +0000
Message-ID: <398727.c2811289674@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#issuecomment-2811289674
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the signatures. I think I’m going to need to look into Sequoia as a replacement for GnuPG ….

Anyway, I confirmed that all of the packages changed in this PR build except for servo, which fails due to having `README.md` and `Readme.md` in one of its vendored crates (i.e., case-insensitive `/tmp` issues). I also confirmed that both Qt 5 and opencv4 build with their workarounds reverted from the last staging-next cycle.
