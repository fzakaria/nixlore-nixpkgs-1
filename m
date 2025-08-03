From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove CUDA 11?
Date: Sun, 03 Aug 2025 19:22:37 +0000
Message-ID: <396522.c3148647289@nixpkgs.nixlore.dev>
In-Reply-To: <396522@nixpkgs.nixlore.dev>
References: <396522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396522#issuecomment-3148647289
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m planning on moving releases prior to 11.8 out of tree to nix-community/cuda-legacy shortly (time permitting).

11.8 will be a little more tricky as there are still packages in-tree which use it.
