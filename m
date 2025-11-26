From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 26 Nov 2025 21:50:09 +0000
Message-ID: <398667.rc2566572415@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2566375870@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2566375870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2566572415
X-GitHub-Login: StealthBadger747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,439 @@
> [...]
> +                    Path to a file containing the TLS certificate.
> +                  '';
> +                  example = "config.sops.secrets.tls_cert.path";
> +                };
> +
> +                public_url = mkOption {
> +                  type = types.nullOr types.str;
> +                  default = null;

Good idea. Done
