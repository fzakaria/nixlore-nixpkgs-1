From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Wed, 05 Mar 2025 01:09:35 +0000
Message-ID: <386983.c2699449457@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2699449457
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that’s about where I got stuck. I started trying to isolate and reproduce the issue to see if a handwritten makefile using separate compilation would give me the same error. I started doing that mostly to check if it’s an issue with how we’re invoking CMake — for example, accidentally passing static libraries to NVCC’s linker.
But I didn’t have the time to pursue it further.
My priority has been on landing the rewrite (among a dozen or so other things which need my attention), so I haven’t revisited it.
