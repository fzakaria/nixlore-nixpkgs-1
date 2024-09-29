From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sun, 29 Sep 2024 01:13:58 +0000
Message-ID: <345171.rc1779828414@nixpkgs.nixlore.dev>
In-Reply-To: <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779828414
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -25,7 +25,7 @@ versionDefinition:
>    ncurses,
>    ocamlPackages,
>    perl,
> -  python311Packages,
> +  python3,

Why did you switch from `python3Packages` to `python3`?
Using `python3Packages` has advantages in terms of splicing.
https://github.com/NixOS/nixpkgs/issues/211340
