From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Tue, 18 Mar 2025 17:06:55 +0000
Message-ID: <389071.rc2001538534@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2001538534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -69,139 +230,129 @@ in {
> [...]
> +          "pm.min_spare_servers" = 2;
> +          "pm.max_spare_servers" = 4;
> +          "pm.max_requests" = 500;
> +        }
> +      '';
>        description = ''
> -        Options for the bookstack PHP pool. See the documentation on `php-fpm.conf`
> +        Options for the Bookstack PHP pool. See the documentation on <literal>php-fpm.conf</literal>

That is the old docbook syntax which is no longer supported IIRC
