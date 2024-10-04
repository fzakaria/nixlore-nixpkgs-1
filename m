From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-kvantum: init at 1.1
Date: Fri, 04 Oct 2024 16:53:04 +0000
Message-ID: <346465.rc1787989996@nixpkgs.nixlore.dev>
In-Reply-To: <346465.patch.b77d656a6e9e@nixpkgs.nixlore.dev>
References: <346465@nixpkgs.nixlore.dev> <346465.patch.b77d656a6e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346465#discussion_r1787989996
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-kvantum/package.nix b/pkgs/by-name/gr/gruvbox-kvantum/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  [
> +    "Gruvbox-Dark-Blue"
> +    "Gruvbox-Dark-Brown"
> +    "Gruvbox-Dark-Green"
> +    "Gruvbox_Light_Blue"
> +    "Gruvbox_Light_Brown"
> +    "Gruvbox_Light_Green"
> +  ]

Probably it's good idea to rename light themes so it won't contain underscores, but I'm not sure
