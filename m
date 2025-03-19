From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add QF0xB to maintainers-list and adopt nwg-display
Date: Wed, 19 Mar 2025 17:05:09 +0000
Message-ID: <391280.rc2003843579@nixpkgs.nixlore.dev>
In-Reply-To: <391280.patch.4723b6a7d0f6@nixpkgs.nixlore.dev>
References: <391280@nixpkgs.nixlore.dev> <391280.patch.4723b6a7d0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391280#discussion_r2003843579
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-displays/package.nix b/pkgs/by-name/nw/nwg-displays/package.nix
> @@ -61,12 +61,12 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://github.com/nwg-piotr/nwg-displays";
>      description = "Output management utility for Sway and Hyprland";
>      license = lib.licenses.mit;
>      platforms = lib.platforms.linux;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ qf0xb ];

```suggestion
    maintainers = with lib.maintainers; [ qf0xb ];
```
