From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: epson-escpr2
Date: Wed, 20 Dec 2023 21:05:21 +0000
Message-ID: <275717.c1865136905@nixpkgs.nixlore.dev>
In-Reply-To: <275717@nixpkgs.nixlore.dev>
References: <275717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275717#issuecomment-1865136905
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries in the ping, the actual maintainers can be checked in the `meta.maintainers` of the package, or by eval of it `nix eval nixpkgs\#legacyPackages.x86_64-linux.epson-escpr2.meta.maintainers` (should work in case you have nix command enabled and a nixpkgs on the NIX_PATH called nixpkgs). 

See  https://github.com/NixOS/nixpkgs/issues/274840 and https://github.com/NixOS/nixpkgs/pull/275009 . That looks to me like the same issue, so please consider closing it, if that PR fixes it.
