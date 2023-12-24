From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 27.3.5 -> 28.1.0
Date: Sun, 24 Dec 2023 11:03:56 +0000
Message-ID: <274692.rc1435805277@nixpkgs.nixlore.dev>
In-Reply-To: <274692.patch.68dced8dc74e@nixpkgs.nixlore.dev>
References: <274692@nixpkgs.nixlore.dev> <274692.patch.68dced8dc74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274692#discussion_r1435805277
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -4,21 +4,21 @@ let
> [...]
> +    "comfy-wide-duo" # Sans   | Wide    | Duospaced  | Yes       |
>      # ------------------------+--------+---------+------------+-----------|
> -    "comfy-wide-motion"       # Slab   | Wide    | Monospaced | Yes       |
> +    "comfy-wide-motion" # Slab   | Wide    | Monospaced | Yes       |
>      "comfy-wide-motion-fixed" # Slab   | Wide    | Monospaced | No        |
> -    "comfy-wide-motion-duo"   # Slab   | Wide    | Duospaced  | Yes       |
> +    "comfy-wide-motion-duo" # Slab   | Wide    | Duospaced  | Yes       |
>    ];

This would be fine if you were working on a markdown file, but this just makes it hard to read now. Please revert this
