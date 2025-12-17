From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing package license on unstable: cudaPackages.* are now unfree
Date: Wed, 17 Dec 2025 01:10:13 +0000
Message-ID: <312766.c3663127070@nixpkgs.nixlore.dev>
In-Reply-To: <312766@nixpkgs.nixlore.dev>
References: <312766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312766#issuecomment-3663127070
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of #437723, the redistributable packages now use licenses from `_cuda.lib.licenses`: https://github.com/NixOS/nixpkgs/blob/ecfbac72895306f54ac6c597e82b98f6d1f55de0/pkgs/development/cuda-modules/_cuda/lib/licenses.nix. You can try adding them to `config.allowlistedLicenses`.
