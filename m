From: "RGBCube" <RGBCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-plus-icons: unstable-2023-12-07 -> 5.3.1
Date: Mon, 22 Apr 2024 12:27:10 +0000
Message-ID: <305716.rc1574670151@nixpkgs.nixlore.dev>
In-Reply-To: <305716.patch.23211a90d8f7@nixpkgs.nixlore.dev>
References: <305716@nixpkgs.nixlore.dev> <305716.patch.23211a90d8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305716#discussion_r1574670151
X-GitHub-Login: RGBCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -8,15 +8,15 @@
> [...]
> +  version = "5.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "SylEleuth";
>      repo = "gruvbox-plus-icon-pack";
> -    rev = "f3109979fe93b31ea14eb2d5c04247a895302ea0";
> -    sha256 = "sha256-EijTEDkPmcDcMhCuL6fOWjU9eXFUwmeOEwfGlxadb1U=";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
