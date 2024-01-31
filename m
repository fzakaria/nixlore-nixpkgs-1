From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.30.1 -> 1.30.3
Date: Wed, 31 Jan 2024 13:06:47 +0000
Message-ID: <285248.rc1472797284@nixpkgs.nixlore.dev>
In-Reply-To: <285248.patch.cc786ff2d0af@nixpkgs.nixlore.dev>
References: <285248@nixpkgs.nixlore.dev> <285248.patch.cc786ff2d0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285248#discussion_r1472797284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
> @@ -37,6 +37,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "Unofficial Bitwarden compatible server written in Rust";
>      homepage = "https://github.com/dani-garcia/vaultwarden";
> +    changelog = "https://github.com/dani-garcia/vaultwarden/releases/tag/${version}";
>      license = licenses.agpl3Only;
>      maintainers = with maintainers; [ msteen ivan ];

Maybe I should replace msteen as they seem to be MIA since end of Mai last year.
