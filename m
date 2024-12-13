From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Fri, 13 Dec 2024 16:17:56 +0000
Message-ID: <359659.rc1884171026@nixpkgs.nixlore.dev>
In-Reply-To: <359659.patch.546ece569b66@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev> <359659.patch.546ece569b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#discussion_r1884171026
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,140 @@
> [...]
> +  version = "17.2";
> +
> +  src = fetchurl {
> +    url = "mirror://postgresql/source/v${finalAttrs.version}/postgresql-${finalAttrs.version}.tar.bz2";
> +    hash = "sha256-gu8nwK83UWldf2Ti2WNYMAX7tqDD32PQ5LQiEdcCEWQ=";
> +  };
> +
> +  __structuredAttrs = true;

Nice.
