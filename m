From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.154.05 -> 550.67
Date: Fri, 22 Mar 2024 20:17:56 +0000
Message-ID: <297237.c2015841936@nixpkgs.nixlore.dev>
In-Reply-To: <297237@nixpkgs.nixlore.dev>
References: <297237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297237#issuecomment-2015841936
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this was merged, X crashes for me:
> 
> ```
> Mar 22 09:32:18 zebul kernel: NVRM: API mismatch: the client has the version 550.54.14, but
>                               NVRM: this kernel module has the version 550.67.  Please
>                               NVRM: make sure that this kernel module and all NVIDIA driver
>                               NVRM: components have the same version.
> Mar 22 09:32:18 zebul /nix/store/c1azc01j043qaz79fcl2bx299h8hf868-gdm-45.0.1/libexec/gdm-x-session[1389]: (EE) Server terminated with error (1). Closing log file.
> ```
> 
> This is likely something wrong with my X configuration, but I want to surface this in case others run into a similar journal message.

I'm honestly not sure how you managed to get an error like that, since it means you're using an older userspace library than the loaded kernel module.
