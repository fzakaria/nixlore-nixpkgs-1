From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: enable MACSEC features
Date: Fri, 24 Nov 2023 19:31:07 +0000
Message-ID: <269696.rc1404613068@nixpkgs.nixlore.dev>
In-Reply-To: <269696.rc1404601904@nixpkgs.nixlore.dev>
References: <269696@nixpkgs.nixlore.dev> <269696.rc1404601904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269696#discussion_r1404613068
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
>      CONFIG_WPS=y
>      CONFIG_WPS_ER=y
>      CONFIG_WPS_NFS=y
> +    CONFIG_MACSEC=y

Yep, must have overlooked that while testing.
