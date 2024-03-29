From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetznerHEAD: init at 0.9pre20221026.
Date: Fri, 29 Mar 2024 17:22:40 +0000
Message-ID: <300023.rc1544713051@nixpkgs.nixlore.dev>
In-Reply-To: <300023.rc1544668070@nixpkgs.nixlore.dev>
References: <300023@nixpkgs.nixlore.dev> <300023.rc1544668070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300023#discussion_r1544713051
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5267,6 +5267,10 @@ self: super: with self; {
>  
>    hetzner = callPackage ../development/python-modules/hetzner { };
>  
> +  hetznerHEAD = callPackage ../development/python-modules/hetzner {
> +    head = true;

We do have other packages like this, e.g. ghcHEAD, mltonHEAD. If there is no recent release and the HEAD version has useful functionality/bug fixes (as this case does), why shouldn’t we add it to the package set?
