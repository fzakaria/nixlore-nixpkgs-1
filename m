From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Thu, 22 Aug 2024 09:24:04 +0000
Message-ID: <336465.rc1726689365@nixpkgs.nixlore.dev>
In-Reply-To: <336465.patch.ff473790a4b0@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.patch.ff473790a4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1726689365
X-GitHub-Login: alyssais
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

Would be a policy change to set this to an rc version.  Usually we update this immediately when the new version comes out (on master), since getting the default updated can take a while (even if nowadays it should only be a couple of weeks).
