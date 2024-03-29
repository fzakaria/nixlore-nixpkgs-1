From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetznerHEAD: init at 0.9pre20221026.
Date: Fri, 29 Mar 2024 16:23:54 +0000
Message-ID: <300023.rc1544668070@nixpkgs.nixlore.dev>
In-Reply-To: <300023.patch.605bd14107cd@nixpkgs.nixlore.dev>
References: <300023@nixpkgs.nixlore.dev> <300023.patch.605bd14107cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300023#discussion_r1544668070
X-GitHub-Login: Rucadi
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

From what I think, maybe it is not a good idea to do it this way, shouldn't this be a private overlay? I don't know if there are more packages that do this, but I'm not a fan.
