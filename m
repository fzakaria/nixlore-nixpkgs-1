From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musl: 1.2.3 -> 1.2.5
Date: Thu, 18 Jul 2024 12:58:30 +0000
Message-ID: <328072.rc1682793261@nixpkgs.nixlore.dev>
In-Reply-To: <328072.rc1682423278@nixpkgs.nixlore.dev>
References: <328072@nixpkgs.nixlore.dev> <328072.rc1682423278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328072#discussion_r1682793261
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +  linuxHeaders,
> +  stdenv,
> +  # Boolean flags
> +  hasLinuxHeaders ? true,
> +  useBSDCompatHeaders ? true,
> +}:
> +let
> +  _sources = callPackage ./sources.nix { };

`sourceInputs`?
