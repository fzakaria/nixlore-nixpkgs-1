From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: 2024.6 -> 2024.7
Date: Sat, 30 Nov 2024 16:56:17 +0000
Message-ID: <356825.rc1864341851@nixpkgs.nixlore.dev>
In-Reply-To: <356825.rc1864305698@nixpkgs.nixlore.dev>
References: <356825@nixpkgs.nixlore.dev> <356825.rc1864305698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356825#discussion_r1864341851
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -138,7 +138,8 @@ stdenv.mkDerivation {
>      changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.gpl3Only;
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = platforms.unix ;
> +    badPlatforms = platforms.darwin;

thanks for the correction!
