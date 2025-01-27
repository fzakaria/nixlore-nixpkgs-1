From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: 0.35.2 -> 0.36.3
Date: Mon, 27 Jan 2025 09:23:23 +0000
Message-ID: <377248.rc1930205388@nixpkgs.nixlore.dev>
In-Reply-To: <377248.patch.36c513967eed@nixpkgs.nixlore.dev>
References: <377248@nixpkgs.nixlore.dev> <377248.patch.36c513967eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377248#discussion_r1930205388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -35,16 +35,16 @@ let
> [...]
>    pname = "netbird";
> -  version = "0.36.3";
> +  version = "0.35.2";
>  
>    src = fetchFromGitHub {
>      owner = "netbirdio";
>      repo = "netbird";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
