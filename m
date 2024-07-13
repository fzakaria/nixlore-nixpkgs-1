From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minio: replace deprecated --config-dir with --certs-dir
Date: Sat, 13 Jul 2024 02:55:09 +0000
Message-ID: <288183.rc1676694089@nixpkgs.nixlore.dev>
In-Reply-To: <288183.rc1485725560@nixpkgs.nixlore.dev>
References: <288183@nixpkgs.nixlore.dev> <288183.rc1485725560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288183#discussion_r1676694089
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -34,7 +34,7 @@ in
>        description = lib.mdDoc "The list of data directories or nodes for storing the objects. Use one path for regular operation and the minimum of 4 endpoints for Erasure Code mode.";
>      };
>  
> -    configDir = mkOption {
> +    certsDir = mkOption {

thank you @jrester for the tip.
