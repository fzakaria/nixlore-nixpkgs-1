From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building TensorFlow with CUDA but without NCCL
Date: Thu, 30 Nov 2023 02:13:11 +0000
Message-ID: <271077.c1832995238@nixpkgs.nixlore.dev>
In-Reply-To: <271077@nixpkgs.nixlore.dev>
References: <271077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271077#issuecomment-1832995238
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten errors any time I've tried to build NCCL for Jetson, but I haven't spent a huge amount of time trying to fix them (mostly missing symbols from what I remember?).

Closest thing to an authoritative denial of NCCL support for Jetson comes from a moderator on the NVIDIA forums: https://forums.developer.nvidia.com/t/can-jetson-orin-support-nccl/232845/9.
