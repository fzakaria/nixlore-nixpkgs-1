From: "laycookie" <laycookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Thu, 29 Aug 2024 02:05:32 +0000
Message-ID: <328972.c2316575557@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2316575557
X-GitHub-Login: laycookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm okay, thanks for trying. I think it would probably be a safe bet to revert my PR then. In the meantime you could probably use a workaround like
> 
> ```nix
> hardware.nvidia.modesetting = false;
> boot.kernelParams = [ "nvidia-drm.modeset=1" ];
> ```
> 
> to get the old behavior. Not sure if there's anything that makes decisions based on `hardware.nvidia.modesetting` though.

Have the same issue as everyone else, however the work around does not work for me. I'm able to boot, however when I try into a wayland compositor with the command `Hyprland` my screen just turns black, I also tried other compositers and the issue persists.

CPU: i7 8700k
GPU: GTX 1080
