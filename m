From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.trfl: remove
Date: Thu, 25 Jul 2024 19:38:05 +0000
Message-ID: <329976.rc1692026799@nixpkgs.nixlore.dev>
In-Reply-To: <329976.patch.e290252db8a7@nixpkgs.nixlore.dev>
References: <329976@nixpkgs.nixlore.dev> <329976.patch.e290252db8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329976#discussion_r1692026799
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15761,8 +15761,6 @@ self: super: with self; {
>  
>    trezor = callPackage ../development/python-modules/trezor { };
>  
> -  trfl = callPackage ../development/python-modules/trfl { };

we need an entry in `python-aliases.nix` and ensure to check for any other packages that depend on it
