From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Sat, 26 Apr 2025 19:49:15 +0000
Message-ID: <401723.rc2061570130@nixpkgs.nixlore.dev>
In-Reply-To: <401723.rc2060762099@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.rc2060762099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2061570130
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

Done!
