From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add QF0xB to maintainers-list and adopt nwg-display
Date: Wed, 19 Mar 2025 17:05:01 +0000
Message-ID: <391280.rc2003843357@nixpkgs.nixlore.dev>
In-Reply-To: <391280.patch.4723b6a7d0f6@nixpkgs.nixlore.dev>
References: <391280@nixpkgs.nixlore.dev> <391280.patch.4723b6a7d0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391280#discussion_r2003843357
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-displays/package.nix b/pkgs/by-name/nw/nwg-displays/package.nix
> @@ -61,12 +61,12 @@ python3Packages.buildPythonApplication rec {
>    # Upstream has no tests
>    doCheck = false;
>  
> -  meta = {
> +  meta = with lib; {

```suggestion
  meta = {
```
