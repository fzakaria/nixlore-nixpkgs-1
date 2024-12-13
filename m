From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: llama-cpp cuda
Date: Fri, 13 Dec 2024 14:13:28 +0000
Message-ID: <364842.c2541552111@nixpkgs.nixlore.dev>
In-Reply-To: <364842@nixpkgs.nixlore.dev>
References: <364842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364842#issuecomment-2541552111
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `llama-cpp` package already exposes the `cudaSupport` parameter: https://github.com/NixOS/nixpkgs/blob/c98a4e03e70be11635313d562f88ec87e86d3e62/pkgs/by-name/ll/llama-cpp/package.nix#L11

The module can be configured to use CUDA-capable llama-cpp using the `package` option: https://github.com/NixOS/nixpkgs/blob/5d67ea6b4b63378b9c13be21e2ec9d1afc921713/nixos/modules/services/misc/llama-cpp.nix#L19
