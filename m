From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 13 Nov 2023 10:28:28 +0000
Message-ID: <263048.c1807886271@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1807886271
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this break torch on x86_64-darwin/aarch64-darwin/aarch64-linux?
> 
> https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.torch.x86_64-darwin https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.torch.aarch64-darwin https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.torch.aarch64-linux

It shouldn't break ``x86_64-darwin`` definitely?
I'm looking into enabling ``aarch64`` for ``openai-triton-llvm``.
