From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: allow importing module without activation
Date: Sat, 18 Nov 2023 07:23:29 +0000
Message-ID: <267764.rc1398120424@nixpkgs.nixlore.dev>
In-Reply-To: <267764.patch.c20f3b70abe2@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev> <267764.patch.c20f3b70abe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764#discussion_r1398120424
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-lxc.nix b/nixos/modules/virtualisation/proxmox-lxc.nix
> @@ -4,6 +4,11 @@ with lib;
>  
>  {
>    options.proxmoxLXC = {
> +    enable = mkOption {
> +      default = true;
> +      type = types.bool;
> +      description = lib.mdDoc "Whether to enable the ProxmoxLXC.";

```suggestion
      description = lib.mdDoc "Whether to enable the Proxmox VE LXC module.";
```
