From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai-triton: 2.0.0 -> 2.1.0
Date: Sat, 09 Dec 2023 00:26:16 +0000
Message-ID: <272364.c1848002291@nixpkgs.nixlore.dev>
In-Reply-To: <272364@nixpkgs.nixlore.dev>
References: <272364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272364#issuecomment-1848002291
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge `nix build --impure --expr 'with import (builtins.getFlake github:tfmoraes/nixpkgs/triton_2.1.0) { config = { cudaSupport = true; cudaCapabilities = [ "8.6" ]; allowUnfree = true; }; }; python3Packages.torch'` is working now.
