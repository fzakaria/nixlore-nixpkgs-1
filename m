From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 10:45:40 +0000
Message-ID: <311394.rc1627491596@nixpkgs.nixlore.dev>
In-Reply-To: <311394.r2098742235@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.r2098742235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1627491596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -167,7 +167,7 @@ let
>      # ensure all required lock files exist, but none more
>      script = ''
>        GLOBIGNORE="${concatStringsSep ":" concurrencyLockfiles}"
> -      rm -f *
> +      rm -f -- *

good catch 👍🏼
