From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: cleanup maintainers, nixos/vaultwarden: drop aliases
Date: Sat, 02 Mar 2024 19:20:01 +0000
Message-ID: <292854.rc1510024480@nixpkgs.nixlore.dev>
In-Reply-To: <292854.patch.b9cf1b5bf26a@nixpkgs.nixlore.dev>
References: <292854@nixpkgs.nixlore.dev> <292854.patch.b9cf1b5bf26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292854#discussion_r1510024480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
> @@ -69,6 +69,6 @@ in buildNpmPackage rec {
>      changelog = "https://github.com/dani-garcia/bw_web_builds/releases/tag/v${version}";
>      platforms = platforms.all;
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ dotlambda msteen mic92 ];
> +    inherit (vaultwarden.meta) maintainers;

@dotlambda or do you want to be moved to the main package?
