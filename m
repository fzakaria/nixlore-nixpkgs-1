From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-vaapi-driver: init fails
Date: Sun, 14 Jul 2024 18:02:48 +0000
Message-ID: <325376.c2227430342@nixpkgs.nixlore.dev>
In-Reply-To: <325376@nixpkgs.nixlore.dev>
References: <325376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325376#issuecomment-2227430342
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like
```nix
boot.kernelParams = ["nvidia.NVreg_PreserveVideoMemoryAllocations=1"];
```
solves the issue. 

Thanks to https://github.com/elFarto/nvidia-vaapi-driver/issues/299#issuecomment-2227423965

Should I close?
