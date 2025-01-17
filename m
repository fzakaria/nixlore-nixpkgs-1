From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] chromium,chromedriver: 131.0.6778.264 -> 132.0.6834.83, {rust,rustPackages}_1_83: init at 1.83.0
Date: Fri, 17 Jan 2025 16:27:36 +0000
Message-ID: <374107.c2598729608@nixpkgs.nixlore.dev>
In-Reply-To: <374107@nixpkgs.nixlore.dev>
References: <374107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374107#issuecomment-2598729608
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me copy the error:
```
FAILED: v8_context_snapshot_generator

ld.lld: error: undefined symbol: __arm_tpidr2_save
>>> referenced by rotate_sme.cc
>>>               obj/third_party/libyuv/v8_context_snapshot_generator.lto.libyuv_sme.a(rotate_sme.o at 94).o:(TransposeWxH_SME)
>>> referenced by rotate_sme.cc
>>>               obj/third_party/libyuv/v8_context_snapshot_generator.lto.libyuv_sme.a(rotate_sme.o at 94).o:(TransposeUVWxH_SME)
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
