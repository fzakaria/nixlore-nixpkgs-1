From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivebox: fix build and add singlefile
Date: Sun, 24 Nov 2024 05:20:53 +0000
Message-ID: <358588.rc1855366742@nixpkgs.nixlore.dev>
In-Reply-To: <358588@nixpkgs.nixlore.dev>
References: <358588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358588#discussion_r1855366742
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11609,6 +11609,10 @@ with pkgs;
>  
>    appdaemon = callPackage ../servers/home-assistant/appdaemon.nix { };
>  
> +  archivebox = callPackage ../by-name/ar/archivebox/package.nix {
> +    python3 = python311;

```suggestion
```
Add `distutils` to `build-system` (I assume) instead.
