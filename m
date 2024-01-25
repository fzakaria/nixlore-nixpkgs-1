From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Thu, 25 Jan 2024 08:27:55 +0000
Message-ID: <283701.rc1466004204@nixpkgs.nixlore.dev>
In-Reply-To: <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1466004204
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  desktopItem = makeDesktopItem {
> +    name = "insomnium";
> +    desktopName = "Insomnium";
> +    comment = "Tiling window manager for macOS along the lines of xmonad.";
> +    icon = "insomnium";
> +    exec = "insomnium %u";
> +    categories = [ "Office" ];

Wouldn't the `Development` category suit this better?
For a list of categories, see: https://specifications.freedesktop.org/menu-spec/menu-spec-1.0.html#category-registry
