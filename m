From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 19 Mar 2024 14:12:25 +0000
Message-ID: <296284.rc1530453905@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1530318366@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1530318366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1530453905
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16560,6 +16560,31 @@ with pkgs;
>      targetLlvm = targetPackages.llvmPackages_17.llvm or llvmPackages_17.llvm;
>    }));
>  
> +  inherit

Yes
