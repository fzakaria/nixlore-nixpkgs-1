From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.13.2 -> 3.13.3
Date: Fri, 23 Aug 2024 23:43:29 +0000
Message-ID: <336878.rc1729610706@nixpkgs.nixlore.dev>
In-Reply-To: <336878.patch.e03bb75aa457@nixpkgs.nixlore.dev>
References: <336878@nixpkgs.nixlore.dev> <336878.patch.e03bb75aa457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336878#discussion_r1729610706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -29,15 +29,15 @@ stdenv.mkDerivation rec {
> [...]
>    # hash afterwards
> -  version = "3.13.2";
> +  version = "3.13.3";
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "nextcloud";

Is there a disadvantage to using
```suggestion
    owner = "nextcloud-releases";
```
?
