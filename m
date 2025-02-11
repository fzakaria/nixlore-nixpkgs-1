From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-imghdr: init at 3.13.0
Date: Tue, 11 Feb 2025 14:01:54 +0000
Message-ID: <368512.rc1950910861@nixpkgs.nixlore.dev>
In-Reply-To: <368512.patch.c6e8d59249ed@nixpkgs.nixlore.dev>
References: <368512@nixpkgs.nixlore.dev> <368512.patch.c6e8d59249ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368512#discussion_r1950910861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15427,6 +15427,8 @@ self: super: with self; {
>  
>    stamina = callPackage ../development/python-modules/stamina { };
>  
> +  standard-imghdr = if pythonOlder "3.13" then null else callPackage ../development/python-modules/standard-imghdr { };

Why the pythonOlder?
