From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Mon, 08 Jan 2024 02:02:09 +0000
Message-ID: <279488.rc1444121669@nixpkgs.nixlore.dev>
In-Reply-To: <279488.r1807944383@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.r1807944383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1444121669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18741,6 +18741,8 @@ with pkgs;
>      llvmPackages = llvmPackages_16;
>    };
>  
> +  ebpf-usb = callPackage ../os-specific/linux/ebpf-usb { };

You can migrate this to by-name hierarchy.
