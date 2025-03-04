From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Tue, 04 Mar 2025 14:37:04 +0000
Message-ID: <383499.rc1979592045@nixpkgs.nixlore.dev>
In-Reply-To: <383499.patch.4f644e0b317f@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev> <383499.patch.4f644e0b317f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#discussion_r1979592045
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -193,6 +219,16 @@ in
> [...]
> +                description = ''
> +                  Cert.pem file.
> +
> +                  See [Cert.pem](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/tunnel-useful-terms/#certpem).
> +                '';
> +                default = null;
> +              };
> +

this `certificateFile` block is duplicated
