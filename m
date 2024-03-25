From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 25 Mar 2024 19:30:36 +0000
Message-ID: <295646.rc1538130924@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.9e2f09922ed4@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.9e2f09922ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538130924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2456,7 +2458,7 @@ self: super: with self; {
>    craft-parts = callPackage ../development/python-modules/craft-parts { };
>  
>    craft-providers = callPackage ../development/python-modules/craft-providers { };
> -

Please fix this in the original commit
