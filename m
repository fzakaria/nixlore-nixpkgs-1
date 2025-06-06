From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Fri, 06 Jun 2025 10:31:46 +0000
Message-ID: <413822.c2948824645@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2948824645
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@daspk04](https://github.com/daspk04) i catch the generated test cxx file via nix develop on btrfs filesystem, maybe you can reproduce this build failure on btrfs volume via nix develop. Also, nix build its drv on /tmp, it depends if you mount tmpfs on /tmp. I guess [@imincik](https://github.com/imincik) mount tmpfs on /tmp.

Thanks @qbisi!

Indeed this makes sense.
