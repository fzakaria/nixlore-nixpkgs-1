From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libaccounts-glib: 1.24 -> 1.26 + some more accounts-sso cleanup
Date: Thu, 04 Jan 2024 14:58:36 +0000
Message-ID: <278673.rc1441860063@nixpkgs.nixlore.dev>
In-Reply-To: <278673.patch.6a98c747dec5@nixpkgs.nixlore.dev>
References: <278673@nixpkgs.nixlore.dev> <278673.patch.6a98c747dec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278673#discussion_r1441860063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaccounts-glib/default.nix b/pkgs/development/libraries/libaccounts-glib/default.nix
> @@ -3,20 +3,17 @@
> [...]
>    outputs = [ "out" "dev" "devdoc" "py" ];
>  
>    src = fetchFromGitLab {
>      owner = "accounts-sso";
>      repo = "libaccounts-glib";
>      rev = version;
> -    sha256 = "0y8smg1rd279lrr9ad8b499i8pbkajmwd4xn41rdh9h93hs9apn7";
> +    sha256 = "sha256-KVKylt+XjLfidsS2KzT7oFXP6rTR528lYAUP8dffu7k=";

```suggestion
    hash = "sha256-KVKylt+XjLfidsS2KzT7oFXP6rTR528lYAUP8dffu7k=";
```
