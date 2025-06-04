From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: 2025.3 -> 2025.6
Date: Wed, 04 Jun 2025 13:57:56 +0000
Message-ID: <413876.rc2126677191@nixpkgs.nixlore.dev>
In-Reply-To: <413876.patch.5daa0703d6c1@nixpkgs.nixlore.dev>
References: <413876@nixpkgs.nixlore.dev> <413876.patch.5daa0703d6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413876#discussion_r2126677191
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
> @@ -115,13 +115,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    inherit openvpn-mullvad;
>    };
>  
>    meta = {
>      description = "Mullvad VPN command-line client tools";
>      homepage = "https://github.com/mullvad/mullvadvpn-app";
> -    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/2025.2/CHANGELOG.md";
> +    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";

(No need to change it back, but the reason I started hardcoding the version -- despite forgetting to ever update it lol -- was so that I could click / copy-paste the link and not have to remember what version I wanted)
