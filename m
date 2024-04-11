From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 18:06:48 +0000
Message-ID: <303417.rc1561425100@nixpkgs.nixlore.dev>
In-Reply-To: <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561425100
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/darwin.nix b/pkgs/by-name/bi/bitwarden-desktop/darwin.nix
> @@ -0,0 +1,25 @@
> +{ pname, meta, fetchurl, undmg, stdenv, ... }:
> +
> +let version = "2024.3.2";

Not sure what the convention is around let bindings or recursive attests for things like this.
