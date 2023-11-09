From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keym: init at unstable-2022-07-10
Date: Thu, 09 Nov 2023 21:00:48 +0000
Message-ID: <264430.rc1388578587@nixpkgs.nixlore.dev>
In-Reply-To: <264430@nixpkgs.nixlore.dev>
References: <264430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264430#discussion_r1388578587
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6960,6 +6960,8 @@ with pkgs;
>  
>    keymapper = callPackage ../tools/inputmethods/keymapper { };
>  
> +  keym = callPackage ../tools/inputmethods/keym {};

Please move the package to `pkgs/by-name` and remove this line
