From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nominatim-ui: rewrite packaging to add missing files and add custom config support
Date: Wed, 02 Jul 2025 18:42:55 +0000
Message-ID: <421464.rc2180755316@nixpkgs.nixlore.dev>
In-Reply-To: <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
References: <421464@nixpkgs.nixlore.dev> <421464.patch.a5c0272928b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421464#discussion_r2180755316
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -1,28 +1,58 @@
> [...]
>    };
>  
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    hash = "sha256-IqwsXEd9RSJhkA4BONTJT4xYMTyG9+zddIpD47v6AFc=";
> +  };
> +
> +  packageJSON = ./package.json;

What's wrong with upstream https://github.com/osm-search/nominatim-ui/blob/master/package.json?
