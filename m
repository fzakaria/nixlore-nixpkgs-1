From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:48:44 +0000
Message-ID: <263203.rc1370851602@nixpkgs.nixlore.dev>
In-Reply-To: <263203@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370851602
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
> @@ -58,14 +58,9 @@ with lib;
>  
>      environment.systemPackages = [ pkgs.kmod ];
>  
> -    system.activationScripts.modprobe = stringAfter ["specialfs"]
> -      ''
> -        # Allow the kernel to find our wrapped modprobe (which searches

The comment is probably worth keeping around.
