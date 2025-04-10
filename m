From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: move to by-name, cleanup
Date: Thu, 10 Apr 2025 11:40:13 +0000
Message-ID: <397405.rc2037150985@nixpkgs.nixlore.dev>
In-Reply-To: <397405.patch.05304f5bbb9d@nixpkgs.nixlore.dev>
References: <397405@nixpkgs.nixlore.dev> <397405.patch.05304f5bbb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397405#discussion_r2037150985
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18155,9 +18155,8 @@ with pkgs;
>      nodejs = nodejs_20;
>    };
>  
> -  or-tools = callPackage ../development/libraries/science/math/or-tools {
> -    inherit (darwin) DarwinTools;
> -    python = python3;
> +  or-tools = callPackage ../by-name/or/or-tools/package.nix {
> +    # inherit (darwin) DarwinTools;

```suggestion
```
