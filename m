From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkLLVMPackages: expose in toplevel
Date: Thu, 17 Apr 2025 19:49:25 +0000
Message-ID: <399550.rc2049550008@nixpkgs.nixlore.dev>
In-Reply-To: <399550.patch.e89e3f344f91@nixpkgs.nixlore.dev>
References: <399550@nixpkgs.nixlore.dev> <399550.patch.e89e3f344f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399550#discussion_r2049550008
X-GitHub-Login: RossComputerGuy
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

I think it should be called `mkLLVMPackages`
