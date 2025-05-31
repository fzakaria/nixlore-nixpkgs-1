From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sat, 31 May 2025 13:51:34 +0000
Message-ID: <398727.c2925214993@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#issuecomment-2925214993
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My thinking was that it seems like we’re pretty set on using the system `libc++` for Darwin, so it’s less clear if we have a use for a Nix‐built `libc++` to justify the maintenance load of the LLVM patching required, so it might make sense to focus this PR on the former and leave thinking about the latter to later?

Essentially, drop the system libc++abi patches and let the `llvmPackages.libcxx` ODR violations continue since they’ve been mostly harmless so far?
