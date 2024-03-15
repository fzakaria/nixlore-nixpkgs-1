From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch: pytorch uses unsupported versions of cuDNN
Date: Fri, 15 Mar 2024 19:15:02 +0000
Message-ID: <294111.c2000302757@nixpkgs.nixlore.dev>
In-Reply-To: <294111@nixpkgs.nixlore.dev>
References: <294111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294111#issuecomment-2000302757
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a reproducer, I would like to include it in https://github.com/ConnorBaker/nix-cuda-test if you don't mind.

I understand that PyTorch has these requirements, but they're also fairly conservative in bumping the version of CUDA/CUDNN that they use/support. I'll think about a way to implement their recommendations as defaults.
