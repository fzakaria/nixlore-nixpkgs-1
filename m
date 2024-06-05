From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: link user-generators
Date: Wed, 05 Jun 2024 07:59:17 +0000
Message-ID: <316168.rc1627199495@nixpkgs.nixlore.dev>
In-Reply-To: <316168.rc1623645484@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev> <316168.rc1623645484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168#discussion_r1627199495
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
> @@ -1,5 +1,22 @@
>  import ../make-test-python.nix (
> -  { pkgs, lib, ... }: {
> +  { pkgs, lib, ... }:

In any case, this is a strict improvement, so let's get it in!
