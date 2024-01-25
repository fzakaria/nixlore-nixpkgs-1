From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: unbreak for cudaPackages_12
Date: Thu, 25 Jan 2024 13:55:33 +0000
Message-ID: <283640.c1910267407@nixpkgs.nixlore.dev>
In-Reply-To: <283640@nixpkgs.nixlore.dev>
References: <283640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283640#issuecomment-1910267407
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's a good point. I also like benchmarks, *especially* when they measure the thing they're supposed to be benchmarking :/

I need to look into adding Magma's test cases as a passthru or something and exposing them separately.

In the meantime, I'm going to take the approach of specifying name-mangling as part of a general update to the magma package.
