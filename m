From: "MartyDog1" <MartyDog1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11-570.144-6.15.drv: fatal error: nv-dmabuf.h: No such file or directory
Date: Sun, 01 Jun 2025 20:40:56 +0000
Message-ID: <412299.c2927864870@nixpkgs.nixlore.dev>
In-Reply-To: <412299@nixpkgs.nixlore.dev>
References: <412299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412299#issuecomment-2927864870
X-GitHub-Login: MartyDog1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS noob here, just installed NixOS today and ran into this issue-- kernel 6.15 with an RTX 5070 video card. 
It was necessary to roll back to the 6.14 kernel and use the NVIDIA open kernel modules to get the drivers functioning.
