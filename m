From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awk-language-server: init at 0.10.6
Date: Wed, 22 Nov 2023 13:53:11 +0000
Message-ID: <269164.rc1402085862@nixpkgs.nixlore.dev>
In-Reply-To: <269164@nixpkgs.nixlore.dev>
References: <269164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269164#discussion_r1402085862
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18330,6 +18330,8 @@ with pkgs;
>  
>    ansible-language-server = callPackage ../development/tools/language-servers/ansible-language-server { };
>  
> +  awk-language-server = callPackage ../development/tools/language-servers/awk-language-server { };

please move to `pkgs/by-name` and remove this
