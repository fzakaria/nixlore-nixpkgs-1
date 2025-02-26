From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wgpu-py: init at 0.21.1
Date: Wed, 26 Feb 2025 18:28:57 +0000
Message-ID: <383803.c2685863864@nixpkgs.nixlore.dev>
In-Reply-To: <383803@nixpkgs.nixlore.dev>
References: <383803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383803#issuecomment-2685863864
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also built and validated the docs now.
All tests apart from version are executed exclusively on Darwin due to what I assume are sandboxing issues on Linux. I'd be very grateful if a reviewer could use the built package and run `wgpu-py`'s `examples/triangle.py` example on a Linux machine, i.e. outside of a sandbox.

Their GitHub workflow references `llvmpipe` (i.e. `mesa.llvmpipeHook`) but that doesn't seem to help.
