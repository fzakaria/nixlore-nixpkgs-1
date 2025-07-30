From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.{clang,mlir}: Mark big-parallel
Date: Wed, 30 Jul 2025 19:25:20 +0000
Message-ID: <401669.c3137566260@nixpkgs.nixlore.dev>
In-Reply-To: <401669@nixpkgs.nixlore.dev>
References: <401669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401669#issuecomment-3137566260
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pwaller, With `separateDebugInfo = false`, the build doesn't require 50GB+ of disk space and 32GB+ of RAM. After updating to nixpkgs-unstable, I noticed that separateDebugInfo is now enabled by default. Unfortunately, on my machine with 32GB RAM, I'm no longer able to compile Clang successfully with this setting enabled. 
Older version of nixpkgs-unstabled had `separateDebugInfo` disabled in clang, and require only ~12gb ram, and 5gb disk.
