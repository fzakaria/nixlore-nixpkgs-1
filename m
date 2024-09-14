From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix eval ".#pkgsCross.aarch64-multiplatform"` loops
Date: Sat, 14 Sep 2024 14:31:16 +0000
Message-ID: <341274.c2351012385@nixpkgs.nixlore.dev>
In-Reply-To: <341274@nixpkgs.nixlore.dev>
References: <341274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341274#issuecomment-2351012385
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-eval-jobs --flake ".#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform" --workers 1` doesn't loop

Can someone on non lazy-trees branch nix try the command in the OP?
