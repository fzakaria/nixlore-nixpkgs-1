From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Sat, 05 Apr 2025 08:08:08 +0000
Message-ID: <395593.c2780548822@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#issuecomment-2780548822
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always run with and without CUDA. Typically this means I do a bunch of `nixpkgs-review` runs:

- `x86_64-linux` without CUDA and with CUDA
- `aarch64-linux` without CUDA, with CUDA for SBSA, and with CUDA for Jetson
- `x86_64-darwin` without CUDA
- `aarch64-darwin` without CUDA

Ideally I'd also have AMD hardware (and more time) and run rounds with `rocmSupport`.
