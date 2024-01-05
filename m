From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Fri, 05 Jan 2024 05:27:34 +0000
Message-ID: <277642.rc1442507049@nixpkgs.nixlore.dev>
In-Reply-To: <277642.rc1441951645@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.rc1441951645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1442507049
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -0,0 +1,96 @@
> +import ./make-test-python.nix ({ pkgs, ... }: let
> +  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
> +
> +  deployerAddress = "192.168.0.1";
> +  targetAddress = "192.168.0.2";

Done :+1:
