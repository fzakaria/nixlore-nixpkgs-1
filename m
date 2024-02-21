From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnzbd: Add configurability of state directory owner and firewall
Date: Wed, 21 Feb 2024 22:27:37 +0000
Message-ID: <281000.rc1498389731@nixpkgs.nixlore.dev>
In-Reply-To: <281000.patch.c49e6bf8b8e2@nixpkgs.nixlore.dev>
References: <281000@nixpkgs.nixlore.dev> <281000.patch.c49e6bf8b8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281000#discussion_r1498389731
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd.nix b/nixos/modules/services/networking/sabnzbd.nix
> @@ -36,6 +36,14 @@ in
> [...]
>        };
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Open ports in the firewall for the sabnzbd web interface
> +        '';

These descriptions should end with a dot.
