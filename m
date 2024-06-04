From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Tue, 04 Jun 2024 12:37:36 +0000
Message-ID: <317138.rc1625929246@nixpkgs.nixlore.dev>
In-Reply-To: <317138.patch.408406c2ff06@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev> <317138.patch.408406c2ff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#discussion_r1625929246
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -14,23 +14,32 @@ in
>  
>    options.programs.ydotool = {
>      enable = lib.mkEnableOption ''
> -      ydotoold system service and install ydotool.
> -      Add yourself to the 'ydotool' group to be able to use it.
> +      Enable ydotoold system service and {command}`ydotool` for members of

https://github.com/NixOS/nixpkgs/blob/78be25a21623159fac10384f2c245e7161b49fe4/lib/options.nix#L98-L103

```suggestion
      ydotoold system service and {command}`ydotool` for members of
```
