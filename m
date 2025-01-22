From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 22 Jan 2025 08:51:03 +0000
Message-ID: <375551.rc1924932104@nixpkgs.nixlore.dev>
In-Reply-To: <375551.rc1924456619@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.rc1924456619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924932104
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hcloud-config.nix b/nixos/modules/virtualisation/hcloud-config.nix
> @@ -0,0 +1,131 @@
> [...]
> +        ''}
> +
> +        if [[ -e /run/hcloud-public-keys ]]; then
> +          echo "configuring root ssh authorized keys..."
> +          install -o root -g root -m 0700 -d /root/.ssh/
> +          mv /run/hcloud-public-keys /root/.ssh/authorized_keys
> +        fi
> +      '';

Note that nixfmt styled this slightly different.
