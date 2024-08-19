From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gersemi: init at 0.15.1
Date: Mon, 19 Aug 2024 13:52:05 +0000
Message-ID: <334747.rc1721829557@nixpkgs.nixlore.dev>
In-Reply-To: <334747.patch.c7b97f1538b2@nixpkgs.nixlore.dev>
References: <334747@nixpkgs.nixlore.dev> <334747.patch.c7b97f1538b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334747#discussion_r1721829557
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gersemi/package.nix b/pkgs/by-name/ge/gersemi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "A formatter to make your CMake code the real treasure";
> +    homepage = "https://github.com/BlankSpruce/gersemi";
> +    license = lib.licenses.mpl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ xeals ];

Please set `meta.mainProgram`.
