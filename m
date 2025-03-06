From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: fix by overriding nodejs from 22 to 20
Date: Thu, 06 Mar 2025 03:27:09 +0000
Message-ID: <386678.rc1982632237@nixpkgs.nixlore.dev>
In-Reply-To: <386678.rc1982259084@nixpkgs.nixlore.dev>
References: <386678@nixpkgs.nixlore.dev> <386678.rc1982259084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386678#discussion_r1982632237
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16894,6 +16894,10 @@ with pkgs;
>      cudaSupport = true;
>    };
>  
> +  math-preview = callPackage ../by-name/ma/math-preview/package.nix {
> +    nodejs = nodejs_20;

:)
