From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Tue, 08 Oct 2024 04:25:43 +0000
Message-ID: <347095.c2398800188@nixpkgs.nixlore.dev>
In-Reply-To: <347095@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095#issuecomment-2398800188
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The toolchain fails to build (or even to evaluate, due to the renaming of `androidNdkVersion`/`androidSdkVersion`). You can test this by trying to do `nix-shell -p pkgsCross.aarch64-android-prebuilt.zlib` without this fix. I am not aware of an issue for this problem.
2. I will squash.
3. Are you sure? the fix is for the whole toolchain, not just compiler-rt.
