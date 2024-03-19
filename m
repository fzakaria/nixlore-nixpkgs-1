From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 19 Mar 2024 12:58:59 +0000
Message-ID: <296284.rc1530318366@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.c635984e73c4@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.c635984e73c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1530318366
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16560,6 +16560,31 @@ with pkgs;
>      targetLlvm = targetPackages.llvmPackages_17.llvm or llvmPackages_17.llvm;
>    }));
>  
> +  inherit

Is that for circumventing the by-name check?
