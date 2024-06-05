From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Wed, 05 Jun 2024 12:56:05 +0000
Message-ID: <314998.rc1627706777@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1624602896@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1624602896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1627706777
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33892,6 +33892,9 @@ with pkgs;
>      toolsOnly = true;
>    };
>  
> +  # variant of qemu building user space emulator only - intended to be used from pkgsStatic
> +  qemu-user = callPackage ../applications/virtualization/qemu/user.nix {};

Done. (Avoided spamming `all-packages.nix` with 30 lines of overrides by introducing a new option as you [previously suggested](pkgs/applications/virtualization/qemu/default.nix).)
