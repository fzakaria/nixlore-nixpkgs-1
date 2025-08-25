From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: 1.6.65 -> 2.0.05
Date: Mon, 25 Aug 2025 22:34:17 +0000
Message-ID: <420657.rc2299287359@nixpkgs.nixlore.dev>
In-Reply-To: <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
References: <420657@nixpkgs.nixlore.dev> <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420657#discussion_r2299287359
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
> @@ -6,31 +6,77 @@
> [...]
> -  mvnHash = "sha256-ouF0Ja3oGrlUCcT0PzI5i9FQ+oLdEhE/LvhJ0QGErvI=";
> +  mvnHash = "sha256-krPOUaJTo5i3imkDvEkBJH3W01y1KypdvitqmZ5JMMA=";
>  
>    doCheck = false; # Needs a running Xorg
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    makeWrapper

```suggestion
    makeWrapper
    copyDesktopItems
```
