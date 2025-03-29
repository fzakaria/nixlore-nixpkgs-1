From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] feroxbuster: 2.10.3 -> 2.11.0
Date: Sat, 29 Mar 2025 09:24:24 +0000
Message-ID: <394022.rc2019760426@nixpkgs.nixlore.dev>
In-Reply-To: <394022.patch.3015bf6e008c@nixpkgs.nixlore.dev>
References: <394022@nixpkgs.nixlore.dev> <394022.patch.3015bf6e008c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394022#discussion_r2019760426
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/feroxbuster/default.nix b/pkgs/tools/security/feroxbuster/default.nix
> @@ -46,6 +41,8 @@ rustPlatform.buildRustPackage rec {
>    # Tests require network access
>    doCheck = false;
>  
> +  passthru.updateScript = nix-update-script { };

`nix-update` worked in the past and the update bot worked as well.
