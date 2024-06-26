From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: local-ai: ggml_cuda_init: failed to initialize CUDA: CUDA driver is a stub library
Date: Wed, 26 Jun 2024 01:03:09 +0000
Message-ID: <320145.c2190319327@nixpkgs.nixlore.dev>
In-Reply-To: <320145@nixpkgs.nixlore.dev>
References: <320145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320145#issuecomment-2190319327
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ggml_cuda_init: failed to initialize CUDA: CUDA driver is a stub library

This is `${cudaPackages.cuda_cudart.stubs}/lib/libcuda.so` being loaded instead of `${addDriverRunpath.driverLink}/lib/libcuda.so`
