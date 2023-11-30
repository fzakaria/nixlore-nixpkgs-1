From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building TensorFlow with CUDA but without NCCL
Date: Thu, 30 Nov 2023 01:52:16 +0000
Message-ID: <271077.c1832979022@nixpkgs.nixlore.dev>
In-Reply-To: <271077@nixpkgs.nixlore.dev>
References: <271077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271077#issuecomment-1832979022
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, PyTorch was patched to handle the possibility that NCCL isn't present in the `cudaPackages` package set:

https://github.com/NixOS/nixpkgs/blob/feeae486deb50aab190d1dd46626a6c5f9f3f698/pkgs/development/python-modules/torch/default.nix#L60-L61

https://github.com/NixOS/nixpkgs/blob/feeae486deb50aab190d1dd46626a6c5f9f3f698/pkgs/development/python-modules/torch/default.nix#L273-L275

https://github.com/NixOS/nixpkgs/blob/feeae486deb50aab190d1dd46626a6c5f9f3f698/pkgs/development/python-modules/torch/default.nix#L360-L363
