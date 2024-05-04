From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: add "wpa2" to authentication.mode enum
Date: Sat, 04 May 2024 12:38:01 +0000
Message-ID: <309028.rc1589979106@nixpkgs.nixlore.dev>
In-Reply-To: <309028.patch.29027e25b5a4@nixpkgs.nixlore.dev>
References: <309028@nixpkgs.nixlore.dev> <309028.patch.29027e25b5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309028#discussion_r1589979106
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -687,14 +687,16 @@ in {
>                    authentication = {
>                      mode = mkOption {
>                        default = "wpa3-sae";
> -                      type = types.enum ["none" "wpa2-sha256" "wpa3-sae-transition" "wpa3-sae"];
> +                      type = types.enum ["none" "wpa2" "wpa2-sha256" "wpa3-sae-transition" "wpa3-sae"];

Maybe rename to "wpa2-psk"?
