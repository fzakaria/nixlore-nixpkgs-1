From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centerpiece: init at 1.0.0
Date: Thu, 04 Apr 2024 16:28:42 +0000
Message-ID: <301329.rc1552041817@nixpkgs.nixlore.dev>
In-Reply-To: <301329.rc1551424331@nixpkgs.nixlore.dev>
References: <301329@nixpkgs.nixlore.dev> <301329.rc1551424331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301329#discussion_r1552041817
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +        wayland
> +      ]
> +    }" $out/bin/centerpiece
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/friedow/centerpiece";
> +    description = "Your trusty omnibox search";

"Your trusty omnibox search" if you don't mind :)
