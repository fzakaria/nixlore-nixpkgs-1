From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] popping-dikr: init at 1.1.2
Date: Thu, 18 Jul 2024 07:34:40 +0000
Message-ID: <327904.rc1682353450@nixpkgs.nixlore.dev>
In-Reply-To: <327904.patch.923dadfb6587@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev> <327904.patch.923dadfb6587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904#discussion_r1682353450
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popping-dikr/package.nix b/pkgs/by-name/po/popping-dikr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    SDL2_ttf
> +    zig.hook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Dikr app that shows itself every now and then";
> +    homepage = "https://github.com/muslimDevCommunity/PoppingDikr";
> +    # license = licenses.mit;

If repo author doesn't declaim it, just set it as unfree.
```suggestion
    # license = licenses.unfree;
```
