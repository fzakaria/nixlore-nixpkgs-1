From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtiofsd: Unable to find a satisfying virtiofsd when starting VM
Date: Fri, 07 Mar 2025 13:02:29 +0000
Message-ID: <347942.c2706405538@nixpkgs.nixlore.dev>
In-Reply-To: <347942@nixpkgs.nixlore.dev>
References: <347942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347942#issuecomment-2706405538
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quoting from the discourse post: https://discourse.nixos.org/t/virt-manager-cannot-find-virtiofsd/26752/10
> 
> The solution is:
> 
> virtualisation.libvirtd = {
>   enable = true;
>   qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
> };

I can confirm that the solution works. Adding this has resolved the issue.
