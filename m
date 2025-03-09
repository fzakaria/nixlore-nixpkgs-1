From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:58:04 +0000
Message-ID: <385145.rc1986344237@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986344237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opencloud.nix b/nixos/tests/opencloud.nix
> @@ -0,0 +1,226 @@
> [...]
> +          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
> +      clientlog:
> +        service_account:
> +          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
> +          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
> +    '';
> +
> +    idmLdapCert = pkgs.runCommand "idm-ldap-cert" { buildInputs = [ pkgs.openssl ]; } ''

Use the snake oil certs from the acme test
