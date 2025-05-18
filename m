From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Sun, 18 May 2025 10:20:37 +0000
Message-ID: <316110.rc2094468912@nixpkgs.nixlore.dev>
In-Reply-To: <316110.rc1691678837@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev> <316110.rc1691678837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r2094468912
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19630,6 +19630,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles { };
>  
> +  spoolman-frontend = callPackage ../by-name/sp/spoolman/frontend.nix { };

Because of
```
frontend = callPackage ./frontend.nix { };
```
we technically don't need to expose spoolman-frontend.
