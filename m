From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 01:36:46 +0000
Message-ID: <383282.rc1966379631@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965576850@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965576850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966379631
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -140,6 +138,54 @@ in
> [...]
> +              '';
> +            };
> +            useHost = mkOption {
> +              type = types.nullOr types.nonEmptyStr;
> +              default = null;
> +              description = ''
> +                An existing Let’s Encrypt certificate to use for this virtual
> +                host. This is useful if you have many subdomains and want to

Look at Nginx & Caddy… not me. 🤷 Would be weird to not have a similar option to them even if I don’t fully understand it.
