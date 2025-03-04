From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rename virtualglLib to virtualgl
Date: Tue, 04 Mar 2025 21:39:17 +0000
Message-ID: <387038.rc1980273079@nixpkgs.nixlore.dev>
In-Reply-To: <387038.rc1979927336@nixpkgs.nixlore.dev>
References: <387038@nixpkgs.nixlore.dev> <387038.rc1979927336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387038#discussion_r1980273079
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1564,6 +1564,7 @@ mapAliases {
>    viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
>    viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
>    virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
> +  virtualglLib = throw "virtualglLib has been removed, as virtualgl has replaced it"; # Added 2025-03-03

That package has been removed, so I feel it doesn't need an alias. It should just throw an error
