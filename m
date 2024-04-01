From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Mon, 01 Apr 2024 04:48:39 +0000
Message-ID: <295653.c2029152827@nixpkgs.nixlore.dev>
In-Reply-To: <295653@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#issuecomment-2029152827
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, runs, and works for me.

Running `nixpkgs-review` now.

EDIT: `nixpkgs-review` went fine (no unexpected breakages), but I GC'ed my stores while I was working on something else and forgot to grab it :'(

```console
./result/bin/numba-cuda-detect 
Found 1 CUDA devices
id 0    b'NVIDIA GeForce RTX 4090'                              [SUPPORTED]
                      Compute Capability: 8.9
                           PCI Device ID: 0
                              PCI Bus ID: 1
                                    UUID: GPU-ca874d65-71c7-ddce-a6e4-2f9f1079af48
                                Watchdog: Disabled
             FP32/FP64 Performance Ratio: 64
Summary:
	1/1 devices are supported
```
