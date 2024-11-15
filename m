From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Fri, 15 Nov 2024 07:39:03 +0000
Message-ID: <353158.rc1843310003@nixpkgs.nixlore.dev>
In-Reply-To: <353158.rc1843293919@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.rc1843293919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1843310003
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -205,7 +205,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          };
>          postgresql = {
>            enable = true;
> -          package = pkgs.postgresql_12;
> +          package = pkgs.postgresql_13;

Thanks, makes sense. Indeed I think the chances for PostgreSQL are rather low to cause breaks that way. In any case, even if we decide to stay with a pinned version, we should try to bump it as far as possible and not to the now-oldest-one, I guess.
