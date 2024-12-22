From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bigpemu: init at 1.17
Date: Sun, 22 Dec 2024 06:00:22 +0000
Message-ID: <366367.rc1894796826@nixpkgs.nixlore.dev>
In-Reply-To: <366367@nixpkgs.nixlore.dev>
References: <366367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366367#discussion_r1894796826
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1440,6 +1440,9 @@ with pkgs;
>  
>    winetricks = callPackage ../applications/emulators/wine/winetricks.nix { };
>  
> +  bigpemu = callPackage ../by-name/bi/bigpemu/package.nix {
> +    buildFHSUserEnv = buildFHSEnv;
> +  };

```suggestion
```
I don't think you need to do `all-packages` anymore with the `by-name` system - unless you're intentionally passing in the FHS system?
