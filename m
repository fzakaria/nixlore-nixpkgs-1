From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Tue, 04 Feb 2025 17:11:41 +0000
Message-ID: <372979.rc1941576476@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1933733372@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1933733372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1941576476
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-ssh-proxy.nix b/nixos/tests/systemd-ssh-proxy.nix
> @@ -0,0 +1,82 @@
> [...]
> +  config,
> +  ...
> +}:
> +# This tests that systemd-ssh-proxy and systemd-ssh-generator work correctly with:
> +# - a local unix socket on the same system
> +# - a vsock socket inside a vm
> +let
> +  privateKey = pkgs.writeText "id_ed25519" ''

I changed the test to use the keys from ssh-keys.nix! :saluting_face:
