From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Fri, 25 Apr 2025 22:58:51 +0000
Message-ID: <401723.rc2060984572@nixpkgs.nixlore.dev>
In-Reply-To: <401723.rc2060762099@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.rc2060762099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2060984572
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11922,7 +11922,7 @@ with pkgs;
>    };
>  
>    clickhouse = callPackage ../servers/clickhouse {
> -    llvmPackages = llvmPackages_16;
> +    llvmPackages = llvmPackages_19;

Sorry, I don't get what you mean; isn't a specific llvmPackages version passed now?
The closest package placed in `by-name` I see does a similar thing.

https://github.com/nixos/nixpkgs/blob/d3637d5ea3f0c13e57a84bb35663723d9a05e22f/pkgs/top-level/all-packages.nix#L11958-L11961
