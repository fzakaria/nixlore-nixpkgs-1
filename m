From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Fri, 28 Feb 2025 18:23:37 +0000
Message-ID: <379331.rc1975849711@nixpkgs.nixlore.dev>
In-Reply-To: <379331@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1975849711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15013,6 +15013,10 @@ with pkgs;
>      backend = "wayland";
>    };
>  
> +  rofi-network-manager-wayland = callPackage ../by-name/ro/rofi-network-manager/package.nix {
> +    backend = "wayland";
> +  };

I am not a fan of those variants. If the other packages also only change the rofi in PATH we should remove them.
