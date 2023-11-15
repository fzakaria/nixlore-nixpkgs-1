From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20230808 -> 20231114
Date: Wed, 15 Nov 2023 01:04:17 +0000
Message-ID: <267551.rc1393502760@nixpkgs.nixlore.dev>
In-Reply-To: <267551.patch.c847da50e292@nixpkgs.nixlore.dev>
References: <267551@nixpkgs.nixlore.dev> <267551.patch.c847da50e292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267551#discussion_r1393502760
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
> @@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://www.intel.com/";
> +    changelog = "https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/releases/tag/${srv.rev}";

```suggestion
    changelog = "https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/releases/tag/${src.rev}";
```
