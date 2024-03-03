From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: cleanup maintainers, nixos/vaultwarden: drop aliases
Date: Sun, 03 Mar 2024 22:59:01 +0000
Message-ID: <292854.rc1510420303@nixpkgs.nixlore.dev>
In-Reply-To: <292854.rc1510024480@nixpkgs.nixlore.dev>
References: <292854@nixpkgs.nixlore.dev> <292854.rc1510024480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292854#discussion_r1510420303
X-GitHub-Login: dotlambda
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

Sure
