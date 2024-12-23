From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 04:58:29 +0000
Message-ID: <367113.rc1895248376@nixpkgs.nixlore.dev>
In-Reply-To: <367113.r2519894627@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev> <367113.r2519894627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#discussion_r1895248376
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18803,6 +18803,8 @@ with pkgs;
>      fltk = fltk13;
>    };
>  
> +  hyprlang-qtutils = callPackage ../by-name/hy/hyprland-qtutils/package.nix { };
> +

```suggestion
```
