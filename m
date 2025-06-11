From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.33.21 -> 0.34.5
Date: Wed, 11 Jun 2025 21:03:02 +0000
Message-ID: <415748.rc2141105004@nixpkgs.nixlore.dev>
In-Reply-To: <415748.patch.51ab4a22784d@nixpkgs.nixlore.dev>
References: <415748@nixpkgs.nixlore.dev> <415748.patch.51ab4a22784d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415748#discussion_r2141105004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilt/package.nix b/pkgs/by-name/ti/tilt/package.nix
> @@ -9,13 +9,13 @@ let
> [...]
>      */
> -    version = "0.33.21";
> +    version = "0.34.5";
>  
>      src = fetchFromGitHub {
>        owner = "tilt-dev";
>        repo = "tilt";
>        rev = "v${version}";

```suggestion
      tag = "v${version}";
```
nit
