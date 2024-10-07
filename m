From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hyprland: 0.43.0 -> 0.44.0, hyprpicker: 0.3.0 -> 0.4.1
Date: Mon, 07 Oct 2024 07:58:23 +0000
Message-ID: <346906.rc1789719471@nixpkgs.nixlore.dev>
In-Reply-To: <346906.patch.51b85c5d1806@nixpkgs.nixlore.dev>
References: <346906@nixpkgs.nixlore.dev> <346906.patch.51b85c5d1806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346906#discussion_r1789719471
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -45,30 +46,50 @@
> [...]
> +    optionals
> +    ;
> +  inherit (lib.strings)
> +    makeBinPath
> +    optionalString
> +    mesonBool
> +    mesonEnable
> +    ;

words can hardly express how much I hate this
