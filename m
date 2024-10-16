From: "sjmonson" <sjmonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] system76-power & system76-scheduler: pkgs.linuxPackages -> pkgs
Date: Wed, 16 Oct 2024 22:52:25 +0000
Message-ID: <342921.rc1803885978@nixpkgs.nixlore.dev>
In-Reply-To: <342921.rc1803876087@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev> <342921.rc1803876087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921#discussion_r1803885978
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -532,11 +532,11 @@ in {
>  
>      system76-acpi = callPackage ../os-specific/linux/system76-acpi { };
>  
> -    system76-power = callPackage ../os-specific/linux/system76-power { };
> +    system76-power = lib.warn "kernelPackages.system76-power is now pkgs.system76-power" (callPackage ../os-specific/linux/system76-power { });

Ack
