From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Wed, 22 Jan 2025 13:38:17 +0000
Message-ID: <357313.rc1925337712@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1923804453@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1923804453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1925337712
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
> @@ -4,56 +4,60 @@
> [...]
> -    repo = pname;
> +    repo = "outlines";
>      tag = version;
> -    hash = "sha256-6VH9BcMRVRf2xvLcK3GNA1pGgAOs95UOlFQ6KxHXwKo=";
> +    hash = "sha256-HuJqLbBHyoyY5ChQQi+9ftvPjLuh63Guk2w6KSZxq6s=";
>    };
>  
>    nativeBuildInputs = [

Thanks, fixed!
