From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Fri, 12 Apr 2024 07:25:26 +0000
Message-ID: <303417.rc1562140597@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561837754@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561837754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1562140597
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -9,12 +9,12 @@ let
>      homepage = "https://bitwarden.com";
>      description = "A secure and free password manager for all of your devices";
>      license = licenses.gpl3;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];

I'm not sure what you mean, but if it helps: the Spotify package does this.
