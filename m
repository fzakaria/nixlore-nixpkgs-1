From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building TensorFlow with CUDA but without NCCL
Date: Thu, 30 Nov 2023 01:59:43 +0000
Message-ID: <271077.c1832985002@nixpkgs.nixlore.dev>
In-Reply-To: <271077@nixpkgs.nixlore.dev>
References: <271077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271077#issuecomment-1832985002
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge we can build for `aarch64-linux`, but Jetson specifically isn't supported by NCCL, since NCCL is only for GPUs connected via PCI-e. Jetson uses a SOC (iirc) so NCCL won't work for it.
