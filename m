From: "afresquet" <afresquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Tue, 16 Jul 2024 21:25:05 +0000
Message-ID: <308854.rc1680082861@nixpkgs.nixlore.dev>
In-Reply-To: <308854.rc1680033746@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.rc1680033746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1680082861
X-GitHub-Login: afresquet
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

I can't find any examples of other AppImages specifying an icon, how do I do it?
