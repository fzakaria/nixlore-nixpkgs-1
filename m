From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 22:47:44 +0000
Message-ID: <303417.rc1561830446@nixpkgs.nixlore.dev>
In-Reply-To: <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561830446
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -1,199 +1,20 @@
> [...]
>      homepage = "https://bitwarden.com";
> -    license = lib.licenses.gpl3;
> -    maintainers = with lib.maintainers; [ amarshall kiwi ];
> +    description = "A secure and free password manager for all of your devices";
> +    license = licenses.gpl3;
>      platforms = [ "x86_64-linux" ];
>      mainProgram = "bitwarden";
> +    maintainers = with lib.maintainers; [ amarshall kiwi ];

Why reordering these? The new order seems just as random as the previous order.
