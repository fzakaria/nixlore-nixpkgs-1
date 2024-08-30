From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.7.0 -> 9.9.1
Date: Fri, 30 Aug 2024 08:56:16 +0000
Message-ID: <337888.rc1738245874@nixpkgs.nixlore.dev>
In-Reply-To: <337888.patch.02f6fcb0398d@nixpkgs.nixlore.dev>
References: <337888@nixpkgs.nixlore.dev> <337888.patch.02f6fcb0398d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337888#discussion_r1738245874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -84,6 +84,7 @@ mapAliases {
>    inherit (pkgs) dotenv-cli; # added 2024-06-26
>    eask = pkgs.eask; # added 2023-08-17
>    inherit (pkgs.elmPackages) elm-test;
> +  eslint = pkgs.eslint; # Added 2024-08-28
>    eslint_d = pkgs.eslint_d; # Added 2023-05-26

```suggestion
  inherit (pkgs) eslint; # Added 2024-08-28
  inherit (pkgs) eslint_d; # Added 2023-05-26
```
