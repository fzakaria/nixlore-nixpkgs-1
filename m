From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Wed, 03 Jul 2024 22:20:43 +0000
Message-ID: <324252.c2207402764@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2207402764
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if what you did or what I did makes any difference, but this is what I did in my configuration to disable GSP:
> 
> ```nix
> boot.kernelParams = ["NVreg_EnableGpuFirmware=0"];
> ```
> 
> You can look at the linked issue to see how I verified whether GSP is enabled or not.

Tried this too, issue persists. By the way for `nvidia-smi -q | grep "GSP"` I get `N/A` with and without modifying kernel params.
