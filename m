From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel xe video card driver: failed to load module -110 error
Date: Wed, 09 Jul 2025 07:53:06 +0000
Message-ID: <423706.c3051566301@nixpkgs.nixlore.dev>
In-Reply-To: <423706@nixpkgs.nixlore.dev>
References: <423706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423706#issuecomment-3051566301
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More informaiton: 

After I added
```nix
 boot.kernelPackages = pkgs.linuxPackages_latest;
```
The problem is solved!

Previously the kernel version is `6.12.35`, now the kernel is `6.15.4`
