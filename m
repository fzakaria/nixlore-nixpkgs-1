From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 30 Nov 2024 14:39:05 +0000
Message-ID: <357643.c2508982281@nixpkgs.nixlore.dev>
In-Reply-To: <357643@nixpkgs.nixlore.dev>
References: <357643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357643#issuecomment-2508982281
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed for the beta version in #358047. To use the beta version, the following config is required:

```nix
hardware.graphics.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
```
