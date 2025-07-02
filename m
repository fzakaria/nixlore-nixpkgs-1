From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_crosswords:_0.3.12_=E2=86=92_0.3.15?=
Date: Wed, 02 Jul 2025 07:25:28 +0000
Message-ID: <415376.rc2179324803@nixpkgs.nixlore.dev>
In-Reply-To: <415376.patch.636a92342bdf@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev> <415376.patch.636a92342bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376#discussion_r2179324803
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
> @@ -1,45 +1,49 @@
> [...]
> -    libadwaita
>      isocodes
>      json-glib
> +    libadwaita
>      libipuz
>    ];
>  
> +  passthru.updateScript = ./update.bash;

I think `nix-update-script { }` is able to handle this?
