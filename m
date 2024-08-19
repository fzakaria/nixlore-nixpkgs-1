From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libmd
Date: Mon, 19 Aug 2024 18:21:15 +0000
Message-ID: <335730.c2297168690@nixpkgs.nixlore.dev>
In-Reply-To: <335730@nixpkgs.nixlore.dev>
References: <335730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335730#issuecomment-2297168690
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So weird, all I did was `nixpkgs-review pr` and then `nix-build nixpkgs -A pkgsCross.x86_64-freebsd.llvmPackages.compiler-rt`. No other errors popped up.
