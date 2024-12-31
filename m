From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ucc with CUDA on unstable-small
Date: Tue, 31 Dec 2024 18:17:06 +0000
Message-ID: <369226.c2566639523@nixpkgs.nixlore.dev>
In-Reply-To: <369226@nixpkgs.nixlore.dev>
References: <369226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369226#issuecomment-2566639523
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d recommend using the same `effectiveStdenv` pattern we use in a few other CUDA-optional packages (for example, onnxruntime: https://github.com/NixOS/nixpkgs/blob/ffd125e27fecc4e5b935413276143a97449fcfd8/pkgs/development/libraries/onnxruntime/default.nix#L38).
