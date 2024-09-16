From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Mon, 16 Sep 2024 23:25:11 +0000
Message-ID: <339619.c2354201599@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2354201599
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of further cleanup, I'd love to move CUDA samples and various other things into the `cudaPackages.tests` attribute set. I think it would allow us to clean up https://github.com/NixOS/nixpkgs/blob/2965ad21668211c74c5147a096a5c8714e3f5e29/pkgs/test/cuda/default.nix.
