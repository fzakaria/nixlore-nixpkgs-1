From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Fri, 07 Jun 2024 09:39:51 +0000
Message-ID: <308854.rc1630947411@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1630947411
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  linuxDerivation = appimageTools.wrapType2 {
> +    inherit pname version src;
> +    desktopItems = [
> +      (makeDesktopItem {
> +        name = pname;
> +        exec = pname;

```suggestion
        name = "creality-print";
        exec = "creality-print";
```
