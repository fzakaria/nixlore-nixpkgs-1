From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liana: 4.0 -> 5.0
Date: Wed, 03 Apr 2024 19:02:27 +0000
Message-ID: <301238.rc1550302243@nixpkgs.nixlore.dev>
In-Reply-To: <301238.patch.ba3f4ec3b97d@nixpkgs.nixlore.dev>
References: <301238@nixpkgs.nixlore.dev> <301238.patch.ba3f4ec3b97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301238#discussion_r1550302243
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liana/package.nix b/pkgs/by-name/li/liana/package.nix
> @@ -32,19 +32,19 @@ let
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "liana";
> -  version = "4.0";
> +  version = "5.0";
>  
>    src = fetchFromGitHub {
>      owner = "wizardsardine";
>      repo = pname;

```suggestion
    repo = "liana";
```
