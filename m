From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.{clang,mlir}: Mark big-parallel
Date: Wed, 30 Jul 2025 19:47:14 +0000
Message-ID: <401669.c3137618629@nixpkgs.nixlore.dev>
In-Reply-To: <401669@nixpkgs.nixlore.dev>
References: <401669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401669#issuecomment-3137618629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR changed neither `separateDebugInfo` nor the build parallelism.  It just changed to which machines it gets scheduled (on Hydra.nixos.org at least, but anyone can use the distinction), which actually can help with the large resource consumption.
