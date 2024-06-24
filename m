From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Mon, 24 Jun 2024 09:07:25 +0000
Message-ID: <321785.rc1650645515@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649750209@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649750209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1650645515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22032,7 +22032,7 @@ with pkgs;
>  
>    libglibutil = callPackage ../development/libraries/libglibutil { };
>  
> -  libgnome-keyring = callPackage ../development/libraries/libgnome-keyring { };
> +  libgnome-keyring = gnome.libgnome-keyring;

I do not think there is a consensus on `lib.warn` yet so I decided to go with status quo for `aliases.nix` and not add it here.
