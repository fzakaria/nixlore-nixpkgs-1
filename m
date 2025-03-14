From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:14:41 +0000
Message-ID: <372979.rc1995860177@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.8a641ddffed5@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.8a641ddffed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995860177
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-ssh-proxy.nix b/nixos/tests/systemd-ssh-proxy.nix
> @@ -0,0 +1,76 @@
> [...]
> +}:
> +# This tests that systemd-ssh-proxy and systemd-ssh-generator work correctly with:
> +# - a local unix socket on the same system
> +# - a vsock socket inside a vm
> +let
> +  inherit (import ./ssh-keys.nix pkgs)
> +    snakeOilEd25519PrivateKey
> +    snakeOilEd25519PublicKey

# 🐍🪔
Wonderful.
