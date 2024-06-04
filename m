From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Tue, 04 Jun 2024 07:17:10 +0000
Message-ID: <316110.rc1625476427@nixpkgs.nixlore.dev>
In-Reply-To: <316110@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r1625476427
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19630,6 +19630,9 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles { };
>  
> +  spoolman = callPackage ../by-name/sp/spoolman/package.nix { };
> +  spoolman-frontend = callPackage ../by-name/sp/spoolman/frontend.nix { };
> +


```suggestion

  spoolman-frontend = callPackage ../by-name/sp/spoolman/frontend.nix { };

```
