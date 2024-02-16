From: "camini" <camini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxPackages.nvidiaPackages.production 535.129.03 -> 535.154.05
Date: Fri, 16 Feb 2024 16:11:10 +0000
Message-ID: <289292.c1948763507@nixpkgs.nixlore.dev>
In-Reply-To: <289292@nixpkgs.nixlore.dev>
References: <289292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289292#issuecomment-1948763507
X-GitHub-Login: camini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing you're on the stable branch since it is already packaged for unstable.
> 
> I'd suggest using `nvidiaPackages.mkDriver` and the attributes from
> 
> https://github.com/NixOS/nixpkgs/blob/979a311fbd179b86200e412a3ed266b64808df4e/pkgs/os-specific/linux/nvidia-x11/default.nix#L36
> to get the driver working for your system.

Is there any documentation about these feature and how to put in my config file?
