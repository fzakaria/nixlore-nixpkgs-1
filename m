From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 07:35:45 +0000
Message-ID: <302489.c2051187572@nixpkgs.nixlore.dev>
In-Reply-To: <302489@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#issuecomment-2051187572
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the patch is on nixpkgs, not on LLVM.

(And actually doesn't need that patch, we can set `-DSANITIZER_MIN_OSX_VERSION=10.10` in cmakeFlags conditionally.
