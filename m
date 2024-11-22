From: "pawsen" <pawsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] urh: 2.9.6 -> 2.9.8; install desktop file
Date: Fri, 22 Nov 2024 15:34:44 +0000
Message-ID: <357930.rc1854127149@nixpkgs.nixlore.dev>
In-Reply-To: <357930.rc1853982473@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev> <357930.rc1853982473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930#discussion_r1854127149
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
> @@ -25,12 +30,36 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = "urh";
> +      icon = "urh";
> +      desktopName = "Universal Radio Hacker";
> +      categories = [ "HamRadio" ];

Thanks, appreciated!
