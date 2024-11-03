From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple64: add desktop file
Date: Sun, 03 Nov 2024 22:52:31 +0000
Message-ID: <353525.rc1827085011@nixpkgs.nixlore.dev>
In-Reply-To: <353525.patch.1e4b73dad805@nixpkgs.nixlore.dev>
References: <353525@nixpkgs.nixlore.dev> <353525.patch.1e4b73dad805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353525#discussion_r1827085011
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
> @@ -91,6 +94,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "simple64";
> +      desktopName = "simple64";
> +      genericName = "Nintendo 64 Emulator";
> +      type = "Application";

This is the default, no need to specify
```suggestion
```
