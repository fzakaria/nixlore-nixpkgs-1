From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:30:04 +0000
Message-ID: <287852.rc1509637917@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509637917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
> @@ -0,0 +1,101 @@
> [...]
> +      supporting interactive development. Factor applications are portable
> +      between all common platforms. Factor can deploy stand-alone applications
> +      on all platforms. Full source code for the Factor project is available
> +      under a BSD license.
> +    '';
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ vrthra spacefrogg ];
> +    platforms = lib.intersectLists platforms.x86_64 platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
