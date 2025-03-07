From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.langchain-*: 250306 update
Date: Fri, 07 Mar 2025 02:52:25 +0000
Message-ID: <387775.rc1984370588@nixpkgs.nixlore.dev>
In-Reply-To: <387775.rc1984368467@nixpkgs.nixlore.dev>
References: <387775@nixpkgs.nixlore.dev> <387775.rc1984368467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387775#discussion_r1984370588
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
> @@ -36,26 +36,35 @@
> [...]
>    };
>  
>    sourceRoot = "${src.name}/libs/community";
>  
>    build-system = [ pdm-backend ];
>  
> +  patches = [
> +    ./rm-blockbuster.patch

Done. Pushing now.
