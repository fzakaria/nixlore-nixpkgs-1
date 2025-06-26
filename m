From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim-ui: init at 3.7.1
Date: Thu, 26 Jun 2025 09:00:26 +0000
Message-ID: <420151.rc2168569848@nixpkgs.nixlore.dev>
In-Reply-To: <420151.patch.a4f9acfc071f@nixpkgs.nixlore.dev>
References: <420151@nixpkgs.nixlore.dev> <420151.patch.a4f9acfc071f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420151#discussion_r2168569848
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "osm-search";
> +    repo = "nominatim-ui";
> +    tag = "v${version}";
> +    hash = "sha256-TliTWDKdIp7Z0uYw5P65i06NQAUNwNymUsSYrihVZFE=";
> +  };
> +
> +  dontBuild = true;

```suggestion
```
Not necessary, since there's no Makefile
