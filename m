From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sun, 29 Sep 2024 01:16:04 +0000
Message-ID: <345171.rc1779828619@nixpkgs.nixlore.dev>
In-Reply-To: <345171.rc1779828414@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.rc1779828414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779828619
X-GitHub-Login: CertainLach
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

Because xen is used in `python-packages.nix`, and everyone there is writing `python3 = python` instead of `python3Packages = python.pkgs`, I was just following a convention
