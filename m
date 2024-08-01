From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:23:18 +0000
Message-ID: <331355.rc1700799630@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700795864@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700795864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700799630
X-GitHub-Login: MattSturgeon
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

I wanted `longDescription` near the bottom because it is, well, kinda long. So I ended up moving both descriptions.
