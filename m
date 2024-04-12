From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Fri, 12 Apr 2024 07:18:55 +0000
Message-ID: <303417.rc1562134066@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561830446@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561830446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1562134066
X-GitHub-Login: Hjdskes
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

I've fixed the ordering and set `sourceProvenance`. I wasn't sure if it was appropriate to set myself as the maintainer for the Darwin version, but if it is I can do that.
