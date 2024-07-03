From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: fix libcuda.so stub
Date: Wed, 03 Jul 2024 22:57:46 +0000
Message-ID: <324387.c2207440561@nixpkgs.nixlore.dev>
In-Reply-To: <324387@nixpkgs.nixlore.dev>
References: <324387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324387#issuecomment-2207440561
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for tacking that ! 
I've just tried and got 
` ggml_cuda_init: failed to initialize CUDA: forward compatibility was attempted on non supported HW`
but almost 99% because I nixos-rebuilt and I have to reboot:
```
➜ nvidia-smi
Failed to initialize NVML: Driver/library version mismatch
``` 
I will try again after a reboot
