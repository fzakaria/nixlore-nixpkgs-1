From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 07:42:28 +0000
Message-ID: <336983.rc1743232591@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742305677@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742305677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1743232591
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +# utilities for creating verity partitions, but it can also be setup manually through
> +# `systemd-veritysetup`.
> +
> +{ lib, pkgs, ... }:
> +
> +let
> +  imageId = "verity-root-image";
> +  imageVersion = "1-rc1";

AFAICT, neither. It's just the default naming scheme used by our repart module. I'm not aware of any other component that uses this scheme.
