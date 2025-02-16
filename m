From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liana: 8.0 -> 9.0
Date: Sun, 16 Feb 2025 14:53:48 +0000
Message-ID: <374471.rc1957344883@nixpkgs.nixlore.dev>
In-Reply-To: <374471.patch.7154e9c82947@nixpkgs.nixlore.dev>
References: <374471@nixpkgs.nixlore.dev> <374471.patch.7154e9c82947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374471#discussion_r1957344883
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liana/package.nix b/pkgs/by-name/li/liana/package.nix
> @@ -39,17 +39,17 @@ let
> [...]
>    pname = "liana";
> -  version = "8.0"; # keep in sync with lianad
> +  version = "9.0"; # keep in sync with lianad
>  
>    src = fetchFromGitHub {
>      owner = "wizardsardine";
>      repo = "liana";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
