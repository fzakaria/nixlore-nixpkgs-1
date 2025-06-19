From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: remove useless callPackage
Date: Thu, 19 Jun 2025 13:46:48 +0000
Message-ID: <417818.rc2157069650@nixpkgs.nixlore.dev>
In-Reply-To: <417818.patch.243dcd684506@nixpkgs.nixlore.dev>
References: <417818@nixpkgs.nixlore.dev> <417818.patch.243dcd684506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417818#discussion_r2157069650
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1909,7 +1909,7 @@ with pkgs;
>  
>    babelfish = callPackage ../shells/fish/babelfish.nix { };
>  
> -  bat-extras = recurseIntoAttrs (lib.makeScope newScope (callPackage ../tools/misc/bat-extras { }));
> +  bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));

On the list 🤢
