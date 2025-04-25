From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Fri, 25 Apr 2025 19:11:05 +0000
Message-ID: <401723.rc2060762099@nixpkgs.nixlore.dev>
In-Reply-To: <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2060762099
X-GitHub-Login: 0xda157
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

would be best to just get the llvmPackages version in the args of the package so it can be moved to by-name
