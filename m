From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Mon, 23 Jun 2025 22:18:29 +0000
Message-ID: <418688.rc2162615051@nixpkgs.nixlore.dev>
In-Reply-To: <418688.rc2162248198@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.rc2162248198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2162615051
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15571,6 +15571,8 @@ self: super: with self; {
>  
>    roonapi = callPackage ../development/python-modules/roonapi { };
>  
> +  root = callPackage ../development/python-modules/root { };

This is a commo  pattern in `python-packages.nix`. I'm surprised that it isn't documented.
