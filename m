From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Wed, 03 Jul 2024 08:16:37 +0000
Message-ID: <324252.c2205385051@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2205385051
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly related issue:
> 
> * [Nvidia disable Open GPU doesn't seem to work on latest Nvidia package (555.58) #323886](https://github.com/NixOS/nixpkgs/issues/323886)

You can try adding `nvidia.NVreg_EnableGpuFirmware=0` to your `kernel.kernelParams` to disable the GSP firmware.
