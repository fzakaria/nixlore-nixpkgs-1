From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Sun, 25 Aug 2024 21:16:21 +0000
Message-ID: <337289.c2308996495@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#issuecomment-2308996495
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall LGTM, one question is: do `cfg.gsp.enable` require additional kernel parameters on non-open drivers?

Nope, per https://github.com/NixOS/nixpkgs/pull/313440:
> The GSP firmware is now used by default on all GPUs which support it. It can be disabled by setting the kernel module parameter NVreg_EnableGpuFirmware=0.
