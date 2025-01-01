From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: add installWrapper option
Date: Wed, 01 Jan 2025 23:03:28 +0000
Message-ID: <368539.rc1900474116@nixpkgs.nixlore.dev>
In-Reply-To: <368539.patch.c783fed7cb0c@nixpkgs.nixlore.dev>
References: <368539@nixpkgs.nixlore.dev> <368539.patch.c783fed7cb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368539#discussion_r1900474116
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swapspace/package.nix b/pkgs/by-name/sw/swapspace/package.nix
> @@ -45,21 +45,24 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Dynamic swap manager for Linux";
>      homepage = "https://github.com/Tookmund/Swapspace";
> -    license = licenses.gpl2Only;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ Luflosi ];
> +    changelog = "https://github.com/Tookmund/Swapspace/releases";

```suggestion
    changelog = "https://github.com/Tookmund/Swapspace/releases/tag/v${finalAttrs.version}";
```
