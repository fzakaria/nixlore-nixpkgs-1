From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 07:08:23 +0000
Message-ID: <328764.rc1685665260@nixpkgs.nixlore.dev>
In-Reply-To: <328764.r2190255503@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.r2190255503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685665260
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11586,6 +11586,8 @@ with pkgs;
>  
>    pfetch = callPackage ../tools/misc/pfetch { };
>  
> +  ppfetch = callPackage ../tools/misc/ppfetch { };
> +

Packages residing below `pkgs/by-name` are automagically discovered and there is no need to declare them in `allpackages.nix`
```suggestion
```
