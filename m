From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Sun, 21 Jul 2024 13:55:30 +0000
Message-ID: <308854.rc1685745424@nixpkgs.nixlore.dev>
In-Reply-To: <308854.rc1680033746@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.rc1680033746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1685745424
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    desktopItems = [
> +      (makeDesktopItem {
> +        name = "creality-print";
> +        exec = "creality-print";
> +        terminal = false;
> +        desktopName = "Creality Print";
> +        comment = meta.description;
> +        categories = [ "Utility" ];

It seems there's a `default.png` in the extracted appimage, so we can just use that
