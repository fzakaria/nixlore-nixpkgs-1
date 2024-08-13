From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 09:53:26 +0000
Message-ID: <334340.c2285847038@nixpkgs.nixlore.dev>
In-Reply-To: <334340@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#issuecomment-2285847038
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on my machine and it works with the `nvidia-open` driver enabled:

```nix
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia.open = true;
```
