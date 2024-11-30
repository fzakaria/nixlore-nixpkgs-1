From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added `boot.modprobeConfig.useUbuntuModuleBlacklist`.
Date: Sat, 30 Nov 2024 22:35:13 +0000
Message-ID: <290330.rc1864582562@nixpkgs.nixlore.dev>
In-Reply-To: <290330.patch.548eb2776de0@nixpkgs.nixlore.dev>
References: <290330@nixpkgs.nixlore.dev> <290330.patch.548eb2776de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290330#discussion_r1864582562
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
> @@ -11,6 +11,10 @@ with lib;
>        default = true;
>      };
>  
> +    boot.modprobeConfig.useUbuntuModuleBlacklist = mkEnableOption (lib.mdDoc "Ubuntu distro's module blacklist") // {

```suggestion
    boot.modprobeConfig.useUbuntuModuleBlacklist = mkEnableOption "Ubuntu distro's module blacklist" // {
```
mdDoc is obsolete.
