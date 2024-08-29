From: "Cyberczy" <Cyberczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyviz: init at 2.0.0a2
Date: Thu, 29 Aug 2024 01:59:09 +0000
Message-ID: <331290.rc1735471296@nixpkgs.nixlore.dev>
In-Reply-To: <331290.rc1734954096@nixpkgs.nixlore.dev>
References: <331290@nixpkgs.nixlore.dev> <331290.rc1734954096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331290#discussion_r1735471296
X-GitHub-Login: Cyberczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "keyviz";
> +      exec = pname;
> +      icon = pname;
> +      desktopName = pname;
> +      genericName = pname;

Done
