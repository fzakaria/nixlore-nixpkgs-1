From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Wed, 09 Apr 2025 17:22:44 +0000
Message-ID: <393795.rc2035812563@nixpkgs.nixlore.dev>
In-Reply-To: <393795.rc2021172194@nixpkgs.nixlore.dev>
References: <393795@nixpkgs.nixlore.dev> <393795.rc2021172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393795#discussion_r2035812563
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -9,15 +9,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "philipl";
>      repo = "vmware-host-modules";
> -    # Developer no longer provides tags for kernel compatibility fixes
> -    # Commit hash for branch workstation-17.6.1 as of 2024-10-15
> -    rev = "3a7595bddb2239c2149d7f730a4b57c8bb120d99";
> -    hash = "sha256-YqRnym5bOZ2ApMegOAeiUNyhsEsF5g1TVALtkUz/v6E=";
> +    tag = "w17.6.3";

Resolved as the kernel module may have a different version than vmware (https://github.com/NixOS/nixpkgs/pull/393795#discussion_r2021708943)
