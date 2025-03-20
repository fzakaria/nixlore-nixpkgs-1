From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Thu, 20 Mar 2025 00:57:57 +0000
Message-ID: <387155.rc2004577767@nixpkgs.nixlore.dev>
In-Reply-To: <387155.rc2003594058@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev> <387155.rc2003594058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#discussion_r2004577767
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -71,6 +71,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    meta = llvm_meta // {
> +    # Very broken since the dependencies aren't propagating at all with tablegen.

tablegen, tblgen, table gen. Idk how many times I've seen different ways for this *thing* to be written as by various people lol. I've updated it to say tblgen.
