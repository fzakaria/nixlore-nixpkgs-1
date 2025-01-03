From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Fri, 03 Jan 2025 01:29:33 +0000
Message-ID: <368672.c2568588737@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2568588737
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I really think that ROCm’s LLVM should be part of the main `llvmPackages_*` derivations if possible. It would help cut down on these kind of issues and divergences to use our existing LLVM build infrastructure if at all possible. We’re trying to accomplish something similar with Swift’s LLVM fork currently.
