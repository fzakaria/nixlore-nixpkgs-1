From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 17:14:21 +0000
Message-ID: <406740.c2960038351@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#issuecomment-2960038351
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, with `checkMeta` set I'm also seeing a bunch of these in the `nixpkgs-review` output:

```console
derivation 'collectx_bringup-1.19.13' has invalid meta attribute 'license'
derivation 'collectx_bringup-1.19.13' has invalid meta attribute 'license'
derivation 'cuda_cccl-11.8.89' has invalid meta attribute 'license'
derivation 'cuda_cccl-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_cudart-11.8.89' has invalid meta attribute 'license'
derivation 'cuda_cudart-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_cuobjdump-11.8.86' has invalid meta attribute 'license'
derivation 'cuda_cuobjdump-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_cupti-11.8.87' has invalid meta attribute 'license'
derivation 'cuda_cupti-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_cuxxfilt-11.8.86' has invalid meta attribute 'license'
derivation 'cuda_cuxxfilt-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_demo_suite-11.8.86' has invalid meta attribute 'license'
derivation 'cuda_demo_suite-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_documentation-11.8.86' has invalid meta attribute 'license'
derivation 'cuda_documentation-12.8.90' has invalid meta attribute 'license'
derivation 'cuda_gdb-11.8.86' has invalid meta attribute 'license'
```
