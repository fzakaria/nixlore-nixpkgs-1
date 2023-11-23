From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Thu, 23 Nov 2023 12:53:37 +0000
Message-ID: <267335.r1746401702@nixpkgs.nixlore.dev>
In-Reply-To: <267335@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#pullrequestreview-1746401702
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For now this looks like a good solution. Technically the `nvidia-uvm` module is only required if the user wants to run CUDA kernels, but we were loading it unconditionally anyway so I don't see this causing problems.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
