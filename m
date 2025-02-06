From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: git -> 21.0.0, init 20.1.0-rc1
Date: Thu, 06 Feb 2025 08:28:33 +0000
Message-ID: <378713.rc1944301358@nixpkgs.nixlore.dev>
In-Reply-To: <378713.r2597975295@nixpkgs.nixlore.dev>
References: <378713@nixpkgs.nixlore.dev> <378713.r2597975295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378713#discussion_r1944301358
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1595,7 +1595,7 @@ mapAliases {
>    openbsdCross = openbsd; # Added 2024-09-06
>  
>    # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
> -  llvmPackages_latest = llvmPackages_19;
> +  llvmPackages_latest = llvmPackages_20;

We've never set this to a release candidate before, as far as I know. I think this should wait until release.
