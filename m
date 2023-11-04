From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] athens: init at 0.12.1
Date: Sat, 04 Nov 2023 19:03:42 +0000
Message-ID: <265349.rc1382444846@nixpkgs.nixlore.dev>
In-Reply-To: <265349@nixpkgs.nixlore.dev>
References: <265349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265349#discussion_r1382444846
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3327,6 +3327,8 @@ with pkgs;
>  
>    async-profiler = callPackage ../development/tools/async-profiler { };
>  
> +  athens = callPackage ../servers/athens { };

You should add this to `pkgs/by-name` instead. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
