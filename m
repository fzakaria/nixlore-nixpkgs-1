From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11-570.144-6.15.drv: fatal error: nv-dmabuf.h: No such file or directory
Date: Fri, 30 May 2025 12:33:55 +0000
Message-ID: <412299.c2922277714@nixpkgs.nixlore.dev>
In-Reply-To: <412299@nixpkgs.nixlore.dev>
References: <412299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412299#issuecomment-2922277714
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works with:
```
pkgs.linuxPackages_6_14.nvidia_x11; 
pkgs.linuxPackages_6_14;
```
