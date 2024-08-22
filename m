From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: add options for controlling theming
Date: Thu, 22 Aug 2024 09:48:21 +0000
Message-ID: <328130.rc1726731793@nixpkgs.nixlore.dev>
In-Reply-To: <328130.patch.ab65220a1af2@nixpkgs.nixlore.dev>
References: <328130@nixpkgs.nixlore.dev> <328130.patch.ab65220a1af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328130#discussion_r1726731793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -58,9 +58,96 @@ in
>          modifiable properties.
>        '';
>      };
> +
> +    theme = {

Why are those not a subtype of the settings type?
