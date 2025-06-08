From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dn42-cacert: init at 0-unstable-2016-01-16
Date: Sun, 08 Jun 2025 20:51:24 +0000
Message-ID: <415051.rc2134823968@nixpkgs.nixlore.dev>
In-Reply-To: <415051.patch.43a1f18c34a6@nixpkgs.nixlore.dev>
References: <415051@nixpkgs.nixlore.dev> <415051.patch.43a1f18c34a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415051#discussion_r2134823968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -40,7 +40,7 @@ in
>      security.pki.certificateFiles = lib.mkOption {
>        type = lib.types.listOf lib.types.path;
>        default = [ ];
> -      example = lib.literalExpression ''[ "''${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" ]'';
> +      example = lib.literalExpression ''[ "''${pkgs.dn42-cacert}/etc/ssl/certs/dn42-ca.crt" ]'';

DN42 people will know, for everyone else changing this example makes no sense.
