From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: mark broken for Darwin
Date: Thu, 25 Jan 2024 04:32:36 +0000
Message-ID: <283524.c1909336110@nixpkgs.nixlore.dev>
In-Reply-To: <283524@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524#issuecomment-1909336110
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh wait. Is it broken for the two darwin platforms? Or only aarch64-darwin? (Will check hydra.)
> 
> Good point, I only have a aarch64-darwin to test that. I see only builds for x86_64-linux on Hydra.

If you have Rosetta enabled, you can do `nix build .#prusa-slicer --system x86_64-darwin` or `nix-build -A prusa-slicer --argstr system x86_64-darwin`.
