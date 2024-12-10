From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 10 Dec 2024 11:35:14 +0000
Message-ID: <357643.c2531318212@nixpkgs.nixlore.dev>
In-Reply-To: <357643@nixpkgs.nixlore.dev>
References: <357643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357643#issuecomment-2531318212
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed for the beta version in #358047. To use the beta version, the following config is required:
> 
> ```
> hardware.graphics.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
> ```

This PR is merged in nixos-24.11. But it still marked as broken when I use the latest kernel `pkgs.linuxPackages_latest`
```
error: Package ‘nvidia-x11-560.35.03-6.12.3’ in /nix/store/mxixd08qh56q3ksmxns23id8n14r0gvj-source/pkgs/os-specific/linux/nvidia-x11/generic.nix:278 is marked as broken, refusing to evaluate
```
