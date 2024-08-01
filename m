From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:19:33 +0000
Message-ID: <331355.rc1700795864@nixpkgs.nixlore.dev>
In-Reply-To: <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700795864
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -136,5 +135,29 @@ buildDotnetModule rec {
> [...]
> +            ```nix
> +            pkgs.nexusmods-app.override {
> +              _7zz = pkgs._7zz-rar;
> +            }
> +            ```
> +          ''
> +      }
> +    '';

The descriptions should probably be at or near the top of the `meta`. Most packages seem to have this crucial information near the top A quick scan seems to confirm this.
