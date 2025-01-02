From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixi: 0.38.0 -> 0.39.4
Date: Thu, 02 Jan 2025 23:03:33 +0000
Message-ID: <366788.rc1901358841@nixpkgs.nixlore.dev>
In-Reply-To: <366788.patch.2307cca54548@nixpkgs.nixlore.dev>
References: <366788@nixpkgs.nixlore.dev> <366788.patch.2307cca54548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366788#discussion_r1901358841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
> @@ -13,30 +13,22 @@
> [...]
>    pname = "pixi";
> -  version = "0.38.0";
> +  version = "0.39.4";
>  
>    src = fetchFromGitHub {
>      owner = "prefix-dev";
>      repo = "pixi";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
