From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: sync config with upstream
Date: Thu, 11 Jul 2024 14:01:52 +0000
Message-ID: <326216.r2171997614@nixpkgs.nixlore.dev>
In-Reply-To: <326216@nixpkgs.nixlore.dev>
References: <326216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326216#pullrequestreview-2171997614
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I found is that the option `CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4=y` from lqx upstream is now completely missing here. Is that meant to be that way? I mean not too long ago we had to force Nix to use LZ4 for this kernel as it doesn't build with ZSTD.

Speaking of build failure, would you take a look at OfBorg's log, please? Looks like something went wrong while building.
