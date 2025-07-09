From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vl-convert-python
Date: Wed, 09 Jul 2025 20:29:54 +0000
Message-ID: <422253.c3053919666@nixpkgs.nixlore.dev>
In-Reply-To: <422253@nixpkgs.nixlore.dev>
References: <422253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422253#issuecomment-3053919666
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with cargo, but I did take a look at the log history for your package in Hydra, and I wonder if something in your dependencies changed. Initially, the aarch46-linux build succeeded in 1.7.0, and then broke between [2025-06-17 and 2025-06-19](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.vl-convert-python.aarch64-linux) during which time no change occurred in your package. [The same failure persisted in 1.8.0](https://hydra.nixos.org/build/300737434/nixlog/1). I just don't what input changed to cause the trouble.
