From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.powernv.boost
Date: Thu, 04 Dec 2025 01:30:28 +0000
Message-ID: <382179.c3609541605@nixpkgs.nixlore.dev>
In-Reply-To: <382179@nixpkgs.nixlore.dev>
References: <382179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382179#issuecomment-3609541605
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that means we should set `all-packages.nix`'s `boost` to `boost189` on PPC (and we can revert the workaround if&when mainline overtakes 1.89?)
