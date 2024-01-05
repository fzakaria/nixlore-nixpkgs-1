From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Fri, 05 Jan 2024 19:50:07 +0000
Message-ID: <277811.rc1443313581@nixpkgs.nixlore.dev>
In-Reply-To: <277811.rc1438863796@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.rc1438863796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1443313581
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20451,6 +20451,8 @@ with pkgs;
>  
>    yodl = callPackage ../development/tools/misc/yodl { };
>  
> +  yourkit-java = callPackage ../development/tools/yourkit-java { };
> +

I misread the limitations of `by-name`. I have committed a change to move the package to that directory instead while keeping an entry in `top-level/all-packages.nix`.
