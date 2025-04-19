From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glitchtip: 4.2.5 -> 4.2.10, refactor
Date: Sat, 19 Apr 2025 18:50:24 +0000
Message-ID: <398613.rc2051558575@nixpkgs.nixlore.dev>
In-Reply-To: <398613.patch.3481e1937ea6@nixpkgs.nixlore.dev>
References: <398613@nixpkgs.nixlore.dev> <398613.patch.3481e1937ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398613#discussion_r2051558575
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16788,6 +16788,8 @@ self: super: with self; {
>  
>    symbolic = callPackage ../development/python-modules/symbolic { };
>  
> +  symbolic_10 = callPackage ../development/python-modules/symbolic/10.nix { };

Versioned attributes are not allowed in `python-packages.nix`. Please use `packageOverrides`.
