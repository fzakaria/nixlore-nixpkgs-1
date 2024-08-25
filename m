From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Sun, 25 Aug 2024 02:36:26 +0000
Message-ID: <336465.rc1730198114@nixpkgs.nixlore.dev>
In-Reply-To: <336465.rc1726689365@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.rc1726689365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1730198114
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1649,7 +1651,7 @@ mapAliases ({
>    openbsdCross = openbsd; # Added 2024-06-18
>  
>    # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
> -  llvmPackages_latest = llvmPackages_18;
> +  llvmPackages_latest = llvmPackages_19;

Gotcha, thank you for the explanation. I will remove that change.
