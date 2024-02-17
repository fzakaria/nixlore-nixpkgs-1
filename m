From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxPackages.nvidiaPackages.production 535.129.03 -> 535.154.05
Date: Sat, 17 Feb 2024 15:20:58 +0000
Message-ID: <289292.c1950234825@nixpkgs.nixlore.dev>
In-Reply-To: <289292@nixpkgs.nixlore.dev>
References: <289292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289292#issuecomment-1950234825
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add compatibility with RTX super card

sry for the dumb question but how is that different than setting
`hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest;`
I've got a RTX3060 that seems to work fine but now I wonder if I am missing anything RTX related ?
