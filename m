From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clang unable to find headers of compiler-rt
Date: Fri, 31 Jan 2025 09:52:03 +0000
Message-ID: <294281.c2626793377@nixpkgs.nixlore.dev>
In-Reply-To: <294281@nixpkgs.nixlore.dev>
References: <294281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294281#issuecomment-2626793377
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, and I think the problem is described well here (if it is the same problem as I suppose):
* https://github.com/NixOS/nixpkgs/issues/365325

Essentially it comes down to whether you're running the build hooks, which is the case if you're in a stdenv (as `nix develop` arranges).
