From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkLLVMPackages: expose in toplevel
Date: Fri, 18 Apr 2025 02:12:13 +0000
Message-ID: <399550.rc2049907490@nixpkgs.nixlore.dev>
In-Reply-To: <399550.rc2049550008@nixpkgs.nixlore.dev>
References: <399550@nixpkgs.nixlore.dev> <399550.rc2049550008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399550#discussion_r2049907490
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6766,6 +6766,8 @@ with pkgs;
>        lldb_20 = llvmPackages_20.lldb;
>        llvm_20 = llvmPackages_20.llvm;
>        bolt_20 = llvmPackages_20.bolt;
> +
> +      llvmMkPackages = llvmPackagesSet.mkPackage;

Updated. I agree it's better that way.
