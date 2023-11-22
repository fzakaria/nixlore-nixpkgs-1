From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Wed, 22 Nov 2023 01:19:16 +0000
Message-ID: <269005.rc1401392029@nixpkgs.nixlore.dev>
In-Reply-To: <269005.patch.cce780da42b9@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.patch.cce780da42b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1401392029
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -566,6 +566,8 @@ with pkgs;
>  
>    copilot-cli = callPackage ../tools/admin/copilot-cli { };
>  
> +  cp-p = callPackage ../tools/misc/cp-p {};

please move to `pkgs/by-name` and remove this
