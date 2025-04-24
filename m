From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cplay-ng: 5.3.1 -> 5.4.0
Date: Thu, 24 Apr 2025 17:47:09 +0000
Message-ID: <400334.rc2058949719@nixpkgs.nixlore.dev>
In-Reply-To: <400334.rc2052671618@nixpkgs.nixlore.dev>
References: <400334@nixpkgs.nixlore.dev> <400334.rc2052671618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400334#discussion_r2058949719
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cplay-ng/package.nix b/pkgs/by-name/cp/cplay-ng/package.nix
> @@ -1,32 +1,27 @@
> [...]
> -
> -  build-system = [
> -    python3.pkgs.setuptools
> -  ];
> +  nativeBuildInputs = [ makeWrapper ];
>  
> -  pyproject = true;
> +  build-system = [ python3Packages.setuptools ];

@emaryn you marked the conversation as resolved, but you didn't comment or push anything, so I unresolved it
