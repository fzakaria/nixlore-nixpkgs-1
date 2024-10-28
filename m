From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/SDDM fails to start on NVIDIA proprietary driver v560.35.03 + Kernel 6.11.0 (Could not initialize egl/EGL not available)
Date: Mon, 28 Oct 2024 14:50:26 +0000
Message-ID: <344167.c2441809148@nixpkgs.nixlore.dev>
In-Reply-To: <344167@nixpkgs.nixlore.dev>
References: <344167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344167#issuecomment-2441809148
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirming using nvidia 565.57.01 is much more stable than previous versions after several hours of running.

Great 👍
Is that with kernel >6.11 ?

> Could not stay on 6.10 as I can´t rebuild with it "because it reached end of life upstream". 

I'm still on 6.10 on my nvidia machine. I didn't notice this issue. 
I switched to 6.10 by this:
```nix
boot.kernelPackages = pkgs.linuxPackages_6_10;
```
