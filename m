From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic when boot.initrd.compressorArgs = [ "-9" ]; for "lz4" compressor
Date: Wed, 25 Oct 2023 15:44:31 +0000
Message-ID: <263215.c1779567116@nixpkgs.nixlore.dev>
In-Reply-To: <263215@nixpkgs.nixlore.dev>
References: <263215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263215#issuecomment-1779567116
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/blob/14fbf575ecd47451dc1b2b3122f56ce8ac670030/pkgs/build-support/kernel/initrd-compressor-meta.nix for the defaults.
I guess the documentation could be clearer that some of the default arguments are required to make it boot..
